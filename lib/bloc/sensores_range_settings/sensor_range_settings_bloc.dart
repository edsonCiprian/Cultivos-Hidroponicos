import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';
import 'package:realtime_repository/realtime_repository.dart';

import '../blocs.dart';

part 'sensor_range_settings_event.dart';
part 'sensor_range_settings_state.dart';

class SensorRangeSettingsBloc extends Bloc<SensorRangeSettingsEvent, SensorRangeSettingsState> {
  SensorRangeSettingsBloc() : super(const SensorRangeSettingsState()) {
    on<MinValueChanged>(_onMinValueChanged);
    on<MaxValueChanged>(_onMaxValueChanged);
    on<SensorRangeDocumentLoaded>(_onSensorRangeDocumentLoaded);
    on<SaveRangeSubmitted>(_onSaveRangeSubmitted);
  }

  void _onMinValueChanged(MinValueChanged event, Emitter<SensorRangeSettingsState> emit) {
    final minValueInput = MinValue.dirty(event.minValue);
    final isValid = Formz.validate([state.maxValue, minValueInput]);
    var next = state.copyWith(
      minValue: minValueInput,
      isValid: isValid,
      editingKey: event.path,
    );
    next = _withUpdatedRange(next, event.path, minValueInput, state.maxValue);
    emit(next);
  }

  void _onMaxValueChanged(MaxValueChanged event, Emitter<SensorRangeSettingsState> emit) {
    final maxValueInput = MinValue.dirty(event.maxValue);
    final isValid = Formz.validate([maxValueInput, state.minValue]);
    var next = state.copyWith(
      maxValue: maxValueInput,
      isValid: isValid,
      editingKey: event.path,
    );
    next = _withUpdatedRange(next, event.path, state.minValue, maxValueInput);
    emit(next);
  }

  SensorRangeSettingsState _withUpdatedRange(
    SensorRangeSettingsState current,
    String path,
    MinValue minValue,
    MinValue maxValue,
  ) {
    final sensorRange = current.sensorRange;
    if (sensorRange is! SensoresRangeSettings) return current;
    if (!minValue.isValid || !maxValue.isValid) return current;
    if (minValue.value.isEmpty || maxValue.value.isEmpty) return current;

    final min = double.tryParse(minValue.value);
    final max = double.tryParse(maxValue.value);
    if (min == null || max == null) return current;

    final changes = SensorSettingRange(valorMinimo: min, valorMaximo: max);
    return current.copyWith(
      sensorRange: _updateValues(path, sensorRange, changes),
    );
  }

  void _onSensorRangeDocumentLoaded(
      SensorRangeDocumentLoaded event, Emitter<SensorRangeSettingsState> emit) {
    emit(state.copyWith(sensorRange: event.sensorRange));
  }

  Future<void> _onSaveRangeSubmitted(
      SaveRangeSubmitted event, Emitter<SensorRangeSettingsState> emit) async {
    final sensorRange = state.sensorRange;
    if (sensorRange is! SensoresRangeSettings) return;

    final existing = sensorRange.rangeFor(event.dataPath);
    final min = state.minValue.isPure || state.minValue.value.isEmpty
        ? existing?.valorMinimo ?? 0
        : double.tryParse(state.minValue.value);
    final max = state.maxValue.isPure || state.maxValue.value.isEmpty
        ? existing?.valorMaximo ?? 0
        : double.tryParse(state.maxValue.value);

    if (min == null || max == null) return;

    final updated = _updateValues(
      event.dataPath,
      sensorRange,
      SensorSettingRange(valorMinimo: min, valorMaximo: max),
    );

    emit(state.copyWith(
      sensorRange: updated,
      status: FormzSubmissionStatus.inProgress,
      isValid: true,
    ));

    final crudBloc = CrudFirestoreBloc(sensoresRepository: RtdbSensoresRepository());
    crudBloc.add(UpdateFirestoreDocument('RangoSensores', updated, event.dataPath));
    emit(state.copyWith(status: FormzSubmissionStatus.success));
  }
}

SensoresRangeSettings _updateValues(
  String itemName,
  SensoresRangeSettings sensorRange,
  SensorSettingRange values,
) {
  final oldestId = sensorRange.id;
  switch (itemName) {
    case 'conductividadElectrica':
      return sensorRange.copyWith(conductividadElectrica: values, id: oldestId);
    case 'humedad':
      return sensorRange.copyWith(humedad: values, id: oldestId);
    case 'lux':
      return sensorRange.copyWith(lux: values, id: oldestId);
    case 'oxigenoDisuelto':
      return sensorRange.copyWith(oxigenoDisuelto: values, id: oldestId);
    case 'potencialHidrogeno':
      return sensorRange.copyWith(potencialHidrogeno: values, id: oldestId);
    case 'tempAgua':
      return sensorRange.copyWith(tempAgua: values, id: oldestId);
    default:
      return sensorRange;
  }
}
