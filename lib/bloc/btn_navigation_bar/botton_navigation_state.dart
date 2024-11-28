part of 'botton_navigation_bloc.dart';
enum BottonNavigationStatus{
  settings,
  sensors,
  report,
  actuators,
  home,
}
class BottonNavigationState extends Equatable {
  final BottonNavigationStatus status;
  final int index;

  const BottonNavigationState._({
    required this.status, required this.index,
  });

  const BottonNavigationState.settings():
        this._(status: BottonNavigationStatus.settings, index: 0);

  const BottonNavigationState.sensors():
        this._(status: BottonNavigationStatus.sensors, index: 1);

  const BottonNavigationState.report():
        this._(status: BottonNavigationStatus.report, index: 2);

  const BottonNavigationState.actuators():
        this._(status: BottonNavigationStatus.actuators, index: 3);

  const BottonNavigationState.home():
        this._(status: BottonNavigationStatus.home, index: 4);


  // TODO: implement props
  List<Object?> get props => [status, index];
}

