import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'botton_navigation_event.dart';
part 'botton_navigation_state.dart';

class BottonNavigationBloc extends Bloc<BottonNavigationEvent, BottonNavigationState> {
  late StreamSubscription _streamSubscription;
  BottonNavigationBloc() : super(BottonNavigationState.home()) {


    on<BottonNavigationSettingsChangedEvent>((event, emit) => emit(BottonNavigationState.settings()));

    on<BottonNavigationSensorsChangedEvent>((event, emit) =>emit(BottonNavigationState.sensors()));

    on<BottonNavigationReportChangedEvent>((event, emit) =>emit(BottonNavigationState.report()));

    on<BottonNavigationActuatorsChangedEvent>((event, emit) =>emit(BottonNavigationState.actuators()));

    on<BottonNavigationHomeChangedEvent>((event, emit) => emit(BottonNavigationState.home()));
  }

}
