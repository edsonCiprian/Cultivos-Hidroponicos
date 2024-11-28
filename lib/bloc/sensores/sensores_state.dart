part of 'sensores_bloc.dart';

abstract class SensoresState extends Equatable {
  const SensoresState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadingSensoresState extends SensoresState{}

class LoadedSensoresState extends SensoresState {
  final List<Sensores> sensoresData;
  const LoadedSensoresState(this.sensoresData);

  @override
  List<Object> get props => [sensoresData];
}

class FailLoadingData extends SensoresState{}