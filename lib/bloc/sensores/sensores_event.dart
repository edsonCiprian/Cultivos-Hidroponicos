part of 'sensores_bloc.dart';

abstract class SensoresEvent extends Equatable {
  const SensoresEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadSensores extends SensoresEvent{
  final String path;
  LoadSensores(this.path);
}

class AddSensores extends SensoresEvent{}

class DeleteSensores extends SensoresEvent{}

class UpdatedSensores extends SensoresEvent{
  final List<Sensores> data;
  const UpdatedSensores(this.data);

  @override
  // TODO: implement props
  List<Object?> get props => [data];
}