part of 'botton_navigation_bloc.dart';

abstract class BottonNavigationEvent extends Equatable {
  const BottonNavigationEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}



class BottonNavigationSettingsChangedEvent extends BottonNavigationEvent{
  const BottonNavigationSettingsChangedEvent(this.status);
  final BottonNavigationStatus status;

  @override
  // TODO: implement props
  List<Object?> get props => [status];
}

class BottonNavigationSensorsChangedEvent extends BottonNavigationEvent{
  const BottonNavigationSensorsChangedEvent(this.status);
  final BottonNavigationStatus status;

  @override
  // TODO: implement props
  List<Object?> get props => [status];
}

class BottonNavigationReportChangedEvent extends BottonNavigationEvent{
  const BottonNavigationReportChangedEvent(this.status);
  final BottonNavigationStatus status;

  @override
  // TODO: implement props
  List<Object?> get props => [status];
}

class BottonNavigationActuatorsChangedEvent extends BottonNavigationEvent{
  const BottonNavigationActuatorsChangedEvent(this.status);
  final BottonNavigationStatus status;

  @override
  // TODO: implement props
  List<Object?> get props => [status];
}

class BottonNavigationHomeChangedEvent extends BottonNavigationEvent{
  const BottonNavigationHomeChangedEvent(this.status);
  final BottonNavigationStatus status;

  @override
  // TODO: implement props
  List<Object?> get props => [status];
}