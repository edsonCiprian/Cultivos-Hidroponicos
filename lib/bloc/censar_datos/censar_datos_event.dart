part of 'censar_datos_bloc.dart';

abstract class CensarDatosEvent extends Equatable {
  const CensarDatosEvent();
}

class SaveDatosCensados extends CensarDatosEvent{
  final String accion;
  const SaveDatosCensados(this.accion);

  @override
  List<Object?> get props => [accion];
}