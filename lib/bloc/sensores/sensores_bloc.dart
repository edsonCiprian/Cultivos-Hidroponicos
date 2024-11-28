import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';

part 'sensores_event.dart';
part 'sensores_state.dart';

class SensoresBloc extends Bloc<SensoresEvent, SensoresState> {
  final SensoresRepository _sensoresRepository;
  StreamSubscription? _sensoresSubscription;

  SensoresBloc({required SensoresRepository sensoresRepository}) :
        _sensoresRepository= sensoresRepository,
        super(LoadingSensoresState()) {
    
          on<LoadSensores>(_onLoadSensores);
          on<UpdatedSensores>(_onUpdatedSensores);
          
          //To implementate on the future
          /*
          on<AddSensores>(_onAddSensores);
          on<DeleteSensores>(_onDeleteSensores);
          */
          
  }

  FutureOr<void> _onLoadSensores(LoadSensores event, Emitter<SensoresState> emit) async{
    try{
      emit(LoadingSensoresState());
      _sensoresSubscription?.cancel();
      _sensoresRepository.sensoresData(event.path).listen(
              (sensores)=> add(UpdatedSensores(sensores)));

    }on Exception{
      emit(FailLoadingData());
    }
  }

  FutureOr<void> _onUpdatedSensores(UpdatedSensores event, Emitter<SensoresState> emit) async{
    emit(LoadedSensoresState(event.data));
  }

  @override
  Future<void> close() {
    // TODO: implement close
    return super.close();
  }
}
