part of 'sensores_status_bloc.dart';

abstract class SensoresStatusEvent extends Equatable {
  const SensoresStatusEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}



class LoadSensoresStatusEvent extends SensoresStatusEvent{
  final String path;
  LoadSensoresStatusEvent(this.path);
}
class UpdatedSensoresStatusEvent extends SensoresStatusEvent{
  final String path;
  final SensoresStatus sensoresStatus;
  const UpdatedSensoresStatusEvent(this.path, this.sensoresStatus);

  @override
  // TODO: implement props
  List<Object?> get props => [sensoresStatus, path];
}
class InsertSensoresStatusEvent extends SensoresStatusEvent{
  final String path;
  final List<SensoresStatus> sensoresStatus;
  const InsertSensoresStatusEvent(this.path, this.sensoresStatus);

  @override
  // TODO: implement props
  List<Object?> get props => [sensoresStatus, path];
}