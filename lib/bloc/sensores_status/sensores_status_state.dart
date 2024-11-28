part of 'sensores_status_bloc.dart';

abstract class SensoresStatusState extends Equatable {
  const SensoresStatusState();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SensoresStatusInitial extends SensoresStatusState {
  @override
  List<Object> get props => [];
}

class LoadingSensoresStatusState extends SensoresStatusState{}

class LoadedSensoresStatusState extends SensoresStatusState{
  final String queryPath;
  final SensoresStatus sensoresStatus;
  const LoadedSensoresStatusState(this.queryPath, this.sensoresStatus);

  @override
  // TODO: implement props
  List<Object?> get props => [sensoresStatus, queryPath];
}

class FailLoadingSensoresStatusState extends SensoresStatusState{}
