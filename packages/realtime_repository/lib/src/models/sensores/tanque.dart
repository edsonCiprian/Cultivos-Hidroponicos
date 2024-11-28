import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/models/models.dart';

import 'package:uuid/uuid.dart';

class Tanque extends SensoresInvernadero{
  final double potencialHidrogeno;
  final double conductividadElectrica;

  Tanque({
    String? id,
    double? temperatura,
    double? potencialHidrogeno,
    double? conductividadElectrica,
  }):
        this.potencialHidrogeno = potencialHidrogeno ?? 0,
        this.conductividadElectrica = conductividadElectrica ?? 0,
        super(id, temperatura);

  @override
  Tanque copyWith({
    double? temperatura, double? potencialHidrogeno,
    double? oxigenoDisuelto, double?conductividadElectrica,
  }) {
    return Tanque(
      id: id,
      temperatura: temperatura ?? this.temperatura,
      potencialHidrogeno: potencialHidrogeno ?? this.potencialHidrogeno,
      conductividadElectrica: conductividadElectrica ?? this.conductividadElectrica,
    );
  }

  @override
  // TODO: implement hashCode
  int get hashCode {
    return temperatura.hashCode^
    potencialHidrogeno.hashCode^
    conductividadElectrica.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other) || other is Tanque &&
        runtimeType == other.runtimeType &&
        temperatura == other.temperatura &&
        potencialHidrogeno == other.potencialHidrogeno &&
        conductividadElectrica == other.conductividadElectrica;
  }

  @override
  String toString() {
    return 'Tanque{ id: $id, temperatura: $temperatura, potencialHidrogeno: $potencialHidrogeno, conductividadElectrica: $conductividadElectrica }';
  }

  @override
  TanqueEntity toEntity() {
    // TODO: implement toEntity
    return TanqueEntity(
      id:id,
      temperatura: temperatura,
      potencialHidrogeno: potencialHidrogeno,
      conductividadElectrica: conductividadElectrica,
    );
  }

  static Tanque fromEntity(TanqueEntity entity) {
    // TODO: implement fromEntity
    return Tanque(
        id: entity.id,
        temperatura: entity.temperatura,
        potencialHidrogeno: entity.potencialHidrogeno,
        conductividadElectrica: entity.conductividadElectrica
    );
  }




}