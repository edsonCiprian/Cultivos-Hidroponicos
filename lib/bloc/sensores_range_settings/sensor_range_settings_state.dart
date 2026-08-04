part of 'sensor_range_settings_bloc.dart';

class SensorRangeSettingsState extends Equatable {
  final FormzSubmissionStatus status;
  final MinValue minValue;
  final MinValue maxValue;
  final GenericCollection? sensorRange;
  final bool isValid;
  final String? editingKey;

  const SensorRangeSettingsState({
    this.minValue = const MinValue.pure(),
    this.maxValue = const MinValue.pure(),
    this.status = FormzSubmissionStatus.initial,
    this.sensorRange,
    this.isValid = false,
    this.editingKey,
  });

  SensorRangeSettingsState copyWith({
    MinValue? minValue,
    MinValue? maxValue,
    FormzSubmissionStatus? status,
    GenericCollection? sensorRange,
    bool? isValid,
    String? editingKey,
  }) {
    return SensorRangeSettingsState(
      minValue: minValue ?? this.minValue,
      maxValue: maxValue ?? this.maxValue,
      status: status ?? this.status,
      sensorRange: sensorRange ?? this.sensorRange,
      isValid: isValid ?? this.isValid,
      editingKey: editingKey ?? this.editingKey,
    );
  }

  @override
  List<Object?> get props =>
      [minValue, maxValue, status, sensorRange, isValid, editingKey];
}
