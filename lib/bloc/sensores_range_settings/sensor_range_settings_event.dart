part of 'sensor_range_settings_bloc.dart';

abstract class SensorRangeSettingsEvent extends Equatable {
  const SensorRangeSettingsEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class MinValueChanged extends SensorRangeSettingsEvent{
  final String minValue;
  const MinValueChanged(this.minValue);
  @override
  // TODO: implement props
  List<Object?> get props => [minValue];
}

class MaxValueChanged extends SensorRangeSettingsEvent{
  final String maxValue;
  final String path;
  const MaxValueChanged(this.maxValue, this.path);

  @override
  // TODO: implement props
  List<Object?> get props => [maxValue, path];
}
class SensorRangeDocumentLoaded extends SensorRangeSettingsEvent{
  final GenericCollection sensorRange;
  const SensorRangeDocumentLoaded(this.sensorRange);
  @override
  // TODO: implement props
  List<Object?> get props => [sensorRange];
}

class SaveRangeSubmitted extends SensorRangeSettingsEvent{
  final String dataPath;
  const SaveRangeSubmitted(this.dataPath);

  @override
  // TODO: implement props
  List<Object?> get props => [dataPath];
}