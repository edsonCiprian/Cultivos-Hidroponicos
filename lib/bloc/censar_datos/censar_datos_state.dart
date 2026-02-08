part of 'censar_datos_bloc.dart';

abstract class CensarDatosState extends Equatable {
  const CensarDatosState();
}

class CensarDatosInitial extends CensarDatosState {
  @override
  List<Object> get props => [];
}

class CensarDatosSaving extends CensarDatosState {
  @override
  List<Object> get props => [];
}

class CensarDatosSaved extends CensarDatosState {
  @override
  List<Object> get props => [];
}

class CensarDatosError extends CensarDatosState {
  final String message;
  const CensarDatosError(this.message);

  @override
  List<Object> get props => [message];
}