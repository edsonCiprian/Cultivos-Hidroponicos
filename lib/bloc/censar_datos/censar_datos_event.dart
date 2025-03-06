part of 'censar_datos_bloc.dart';

abstract class CensarDatosEvent extends Equatable {
  const CensarDatosEvent();
}

class SaveDatosCensados extends CensarDatosEvent{
  final PeticionesAppEntity censarDatos;
  const SaveDatosCensados(this.censarDatos);

  @override
  List<Object?> get props => [censarDatos];
}