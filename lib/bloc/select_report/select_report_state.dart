part of 'select_report_bloc.dart';

abstract class SelectReportState extends Equatable {
  const SelectReportState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SelectReportInitial extends SelectReportState {
  @override
  List<Object> get props => [];
}

class LoadingSelectedReportState extends SelectReportState{}

class ListaDeReportesCargado extends SelectReportState{
  final String path;
  ListaDeReportesCargado(this.path);

  @override
  // TODO: implement props
  List<Object?> get props => [path];
}

class LoadedSelectedReportState extends SelectReportState{
  final List<Sensores> selectReport;


  const LoadedSelectedReportState(
      this.selectReport,

      );
  @override
  // TODO: implement props
  List<Object?> get props => [selectReport];
}

class FailedLoadingReportState extends SelectReportState{}