part of 'select_report_bloc.dart';

abstract class SelectReportEvent extends Equatable {
  const SelectReportEvent();
}

class LoadSelectedReport extends SelectReportEvent{
  final String filtro1;
  const LoadSelectedReport(this.filtro1);

  @override
  // TODO: implement props
  List<Object?> get props => [filtro1];

  @override
  String toString() =>'LoadSelectedReport { selector: $filtro1 }';
}

class UpdateSensorsCollections extends SelectReportEvent{
  final List<Sensores> sensoresCollection;
  const UpdateSensorsCollections(this.sensoresCollection);

  @override
  // TODO: implement props
  List<Object?> get props => [sensoresCollection];

  @override
  String toString() => 'UpdateSensores { Sensores: $sensoresCollection }';
}