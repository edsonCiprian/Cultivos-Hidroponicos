
import 'package:equatable/equatable.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';
import 'package:realtime_repository/realtime_repository.dart';

abstract class SensorRangeSettingsState extends Equatable {
  const SensorRangeSettingsState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadedRangeState extends SensorRangeSettingsState{
  final GenericCollection? sensorRange;
  const LoadedRangeState(this.sensorRange);
  @override
  // TODO: implement props
  List<Object?> get props => [sensorRange];
}

class SensorRangeState extends SensorRangeSettingsState {
  final FormzSubmissionStatus status;
  final MinValue minValue;
  final MinValue maxValue;

  const SensorRangeState({
    this.minValue = const MinValue.pure(),
    this.maxValue = const MinValue.pure(),
    this.status = FormzSubmissionStatus.initial,
  });

  SensorRangeState copyWith({
    MinValue ? minValue,
    MinValue ? maxValue,
    FormzSubmissionStatus ? status,
  }) {

    return SensorRangeState(
      minValue: minValue ?? this.minValue,
      maxValue: maxValue ?? this.maxValue,
      status: status ?? this.status,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [minValue, maxValue, status];
}
