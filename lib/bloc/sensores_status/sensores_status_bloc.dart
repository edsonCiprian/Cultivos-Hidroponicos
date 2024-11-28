import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';

part 'sensores_status_event.dart';
part 'sensores_status_state.dart';

class SensoresStatusBloc extends Bloc<SensoresStatusEvent, SensoresStatusState> {
  final SensoresRepository _sensoresRepository;
  StreamSubscription? _streamSubscription;

  SensoresStatusBloc({required SensoresRepository sensoresRepository}) :
        _sensoresRepository = sensoresRepository,
        super(LoadingSensoresStatusState()) {

      on<LoadSensoresStatusEvent>(_onLoadSensoresStatusEvent);
      on<UpdatedSensoresStatusEvent>(_onUpdatedSensoresStatusEvent);
  }

  /*FutureOr<void> _onLoadSensoresStatusEvent(LoadSensoresStatusEvent event, Emitter<SensoresStatusState> emit) async {
    try{
      emit(LoadingSensoresStatusState());
      _streamSubscription?.cancel();
       _sensoresRepository.sensoresState(event.path).then(
              (sensoresStatus) => add(UpdatedSensoresStatusEvent(event.path, sensoresStatus)));
    }on Exception{
      emit(FailLoadingSensoresStatusState());
    }
  }*/

  FutureOr<void> _onLoadSensoresStatusEvent(LoadSensoresStatusEvent event, Emitter<SensoresStatusState> emit) async {
    try{
      emit(LoadingSensoresStatusState());
      _streamSubscription?.cancel();
      _sensoresRepository.ReadSensoresStatus(event.path).listen(
              (sensoresStatus) => add(UpdatedSensoresStatusEvent(event.path, sensoresStatus)));
    }on Exception{
      emit(FailLoadingSensoresStatusState());
    }
  }

  FutureOr<void> _onUpdatedSensoresStatusEvent(UpdatedSensoresStatusEvent event, Emitter<SensoresStatusState> emit) {
    emit(LoadedSensoresStatusState(event.path, event.sensoresStatus));
  }

  @override
  Future<void> close() {
    // TODO: implement close

    return super.close();
  }
}

