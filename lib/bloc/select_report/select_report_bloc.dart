import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';
import '../blocs.dart';
part 'select_report_event.dart';
part 'select_report_state.dart';

class SelectReportBloc extends Bloc<SelectReportEvent, SelectReportState> {
  //Atributos
  final SensoresBloc _sensoresBloc;
  late StreamSubscription _sensoresSubscription;

  SelectReportBloc({required SensoresBloc sensoresBloc}) :
        _sensoresBloc = sensoresBloc,
        super(
          sensoresBloc.state is LoadedSensoresState
          ?
        LoadedSelectedReportState(
          (sensoresBloc.state as LoadedSensoresState).sensoresData,)
            :LoadingSelectedReportState()) {

          on<LoadSelectedReport>(_onLoadSelectedReport);
  }

  FutureOr<void> _onLoadSelectedReport(LoadSelectedReport event, Emitter<SelectReportState> emit) async{
    try{
      if (event.filtro1 == "Germinador") {
        print("El estado se encuentra aqui Ger");
        emit(ListaDeReportesCargado("germinador"));
      } else if (event.filtro1 == "Tanque") {
        print("El estado se encuentra aqui Tanque");
        emit(ListaDeReportesCargado("tanque"));
      } else if (event.filtro1 == "Medio") {
        print("El estado se encuentra aqui Medio");
        emit(ListaDeReportesCargado("medio"));
      } else if (event.filtro1 == "Plantas") {
        print("El estado se encuentra aqui Plantas");
        emit(ListaDeReportesCargado("plantas"));
      }
    }on Exception{
      emit(FailedLoadingReportState());
    }
  }
}
