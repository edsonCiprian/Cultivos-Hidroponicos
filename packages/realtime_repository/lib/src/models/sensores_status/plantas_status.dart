
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

class PlantasStatus extends SensoresStatus{
  final bool conductividadElectrica;
  final bool oxigenoDisuelto;
  final bool potencialHidrogeno;


  PlantasStatus({
    String? id,
    bool? conductividadElectrica,
    bool? oxigenoDisuelto,
    bool? potencialHidrogeno,
    bool? temperatura,
  }):
        this.conductividadElectrica = conductividadElectrica ?? false,
        this.oxigenoDisuelto = oxigenoDisuelto ?? false,
        this.potencialHidrogeno = potencialHidrogeno ?? false,
        super(id:id, temperatura: temperatura);

  @override
  PlantasStatus copyWith({
    bool?conductividadElectrica,  bool? oxigenoDisuelto, bool? potencialHidrogeno, bool? temperatura,
  }) {
    return PlantasStatus(
      id: id,
      conductividadElectrica: conductividadElectrica ?? this.conductividadElectrica,
      oxigenoDisuelto: oxigenoDisuelto ?? this.oxigenoDisuelto,
      potencialHidrogeno: potencialHidrogeno ?? this.potencialHidrogeno,
      temperatura: temperatura ?? this.temperatura,
    );
  }

  @override
  // TODO: implement hashCode
  int get hashCode {
    return temperatura.hashCode^
    potencialHidrogeno.hashCode^
    oxigenoDisuelto.hashCode^
    conductividadElectrica.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other) || other is Plantas &&
        runtimeType == other.runtimeType &&
        temperatura == other.temperatura &&
        potencialHidrogeno == other.potencialHidrogeno &&
        oxigenoDisuelto == other.oxigenoDisuelto &&
        conductividadElectrica == other.conductividadElectrica;
  }

  @override
  String toString() {
    return 'PlantasStatus{ id: $id, temperatura: $temperatura, potencialHidrogeno: $potencialHidrogeno, oxigenoDisuelto: $oxigenoDisuelto, conductividadElectrica: $conductividadElectrica }';
  }

  @override
  PlantasStatusEntity toEntity() {
    // TODO: implement toEntity
    return PlantasStatusEntity(
      id:id,
      conductividadElectrica: conductividadElectrica,
      oxigenoDisuelto: oxigenoDisuelto,
      potencialHidrogeno: potencialHidrogeno,
      temperatura: temperatura,
    );
  }

  static PlantasStatus fromEntity(PlantasStatusEntity entity) {
    // TODO: implement fromEntity
    return PlantasStatus(
        id: entity.id,
        conductividadElectrica: entity.conductividadElectrica,
        oxigenoDisuelto: entity.oxigenoDisuelto,
        potencialHidrogeno: entity.potencialHidrogeno,
        temperatura: entity.temperatura,
    );
  }




}