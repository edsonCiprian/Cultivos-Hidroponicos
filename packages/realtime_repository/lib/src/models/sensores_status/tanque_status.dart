

import 'package:uuid/uuid.dart';

import '../../../realtime_repository.dart';

class TanqueStatus extends SensoresStatus{
  final bool conductividadElectrica;
  final bool potencialHidrogeno;


  TanqueStatus({
    String? id,
    bool? conductividadElectrica,
    bool? potencialHidrogeno,
    bool? temperatura,

  }):
        this.potencialHidrogeno = potencialHidrogeno ?? false,
        this.conductividadElectrica = conductividadElectrica ?? false,
        super(id: id, temperatura: temperatura);

  @override
  TanqueStatus copyWith({
    bool? temperatura, bool? potencialHidrogeno,
    bool? oxigenoDisuelto, bool?conductividadElectrica,
  }) {
    return TanqueStatus(
      id: id,
      conductividadElectrica: conductividadElectrica ?? this.conductividadElectrica,
      potencialHidrogeno: potencialHidrogeno ?? this.potencialHidrogeno,
      temperatura: temperatura ?? this.temperatura,

    );
  }

  @override
  // TODO: implement hashCode
  int get hashCode {
    return conductividadElectrica.hashCode^
    potencialHidrogeno.hashCode^
    temperatura.hashCode;

  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other) || other is Tanque &&
        runtimeType == other.runtimeType &&
        conductividadElectrica == other.conductividadElectrica&&
        potencialHidrogeno == other.potencialHidrogeno&&
        temperatura == other.temperatura;
  }

  @override
  String toString() {
    return 'TanqueStatus{ id: $id, conductividadElectrica: $conductividadElectrica,  potencialHidrogeno: $potencialHidrogeno, temperatura: $temperatura }';
  }

  @override
  TanqueStatusEntity toEntity() {
    // TODO: implement toEntity
    return TanqueStatusEntity(
      id:id,
      conductividadElectrica: conductividadElectrica,
      potencialHidrogeno: potencialHidrogeno,
      temperatura: temperatura,
    );
  }

  static TanqueStatus fromEntity(TanqueStatusEntity entity) {
    // TODO: implement fromEntity
    return TanqueStatus(
        id: entity.id,
        conductividadElectrica: entity.conductividadElectrica,
        potencialHidrogeno: entity.potencialHidrogeno,
        temperatura: entity.temperatura,

    );
  }




}