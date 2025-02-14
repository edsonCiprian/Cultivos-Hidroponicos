import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';
import 'package:realtime_repository/realtime_repository.dart';

import '../blocs.dart';

part 'sensor_range_settings_event.dart';
part 'sensor_range_settings_state.dart';

class SensorRangeSettingsBloc extends Bloc<SensorRangeSettingsEvent, SensorRangeSettingsState> {
  SensorRangeSettingsBloc() : super(SensorRangeSettingsState()) {

    on<MinValueChanged>(_onMinValueChanged);
    on<MaxValueChanged>(_onMaxValueChanged);
    on<SensorRangeDocumentLoaded>(_onSensorRangeDocumentLoaded);
    on<SaveRangeSubmitted>(_onSaveRangeSubmitted);
  }

  FutureOr<void> _onMinValueChanged(MinValueChanged event, Emitter<SensorRangeSettingsState> emit) {
    final minValueInput = MinValue.dirty(event.minValue);
    emit(
      state.copyWith(
        minValue: minValueInput,
        isValid: Formz.validate([state.maxValue, minValueInput]),
      ),
    );
  }

  FutureOr<void> _onMaxValueChanged(MaxValueChanged event, Emitter<SensorRangeSettingsState> emit) async{

    final maxValueInput = MinValue.dirty(event.maxValue);
    emit(
        state.copyWith(
        maxValue: maxValueInput,
        isValid: await Formz.validate([maxValueInput, state.minValue]),
      ),);
    SensoresRangeSettings aux = await state.sensorRange as SensoresRangeSettings;
    SensorSettingRange changes = await SensorSettingRange(
        valorMinimo: double.parse(state.minValue.value),
        valorMaximo: double.parse(state.maxValue.value)
    );

    emit(await state.copyWith(sensorRange: await _updateValues(event.path, aux, changes)));
  }



  FutureOr<void> _onSensorRangeDocumentLoaded(SensorRangeDocumentLoaded event, Emitter<SensorRangeSettingsState> emit) {
    emit(
      state.copyWith(sensorRange: event.sensorRange),
    );
  }

  FutureOr<void> _onSaveRangeSubmitted(SaveRangeSubmitted event, Emitter<SensorRangeSettingsState> emit)async  {
    print("Item name ");

    print(state.sensorRange.toString());
    if(state.isValid){
      emit(state.copyWith(status: FormzSubmissionStatus.inProgress));
      //
      print(state.sensorRange.toString());
      CrudFirestoreBloc aux = CrudFirestoreBloc(sensoresRepository: RtdbSensoresRepository());
      aux.add(await UpdateFirestoreDocument("RangoSensores", state.sensorRange!, event.dataPath));
      emit(state.copyWith(status: FormzSubmissionStatus.success));
    }

  }
}

SensoresRangeSettings _updateValues(String itemName, SensoresRangeSettings sensorRange, SensorSettingRange values){
  print("ID from document*****************+");
  String oldest_id = sensorRange.id;
  switch(itemName){
    case "conductividadElectrica":
      {return sensorRange.copyWith(conductividadElectrica: values, id: oldest_id);}break;
    case "humedad":
      {return sensorRange.copyWith(humedad: values);}break;
    case "lux":
      {return sensorRange.copyWith(lux: values);}break;
    case "oxigenoDisuelto":
      {return sensorRange.copyWith(oxigenoDisuelto: values);}break;
    case "potencialHidrogeno":
      {return sensorRange.copyWith(potencialHidrogeno: values);}break;
    case "tempAgua":
      {return sensorRange.copyWith(tempAgua: values);}break;
    /*case "tempMedio":
      {return sensorRange.copyWith(tempMedio: values);}break;*/

    default: {return sensorRange;}break;
  }

}