import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:uuid/uuid.dart';

class Plantas extends SensoresInvernadero{
  final double potencialHidrogeno;
  final double oxigenoDisuelto;
  final double conductividadElectrica;

  Plantas({
    String? id,
    double? temperatura,
    double? potencialHidrogeno,
    double? oxigenoDisuelto,
    double? conductividadElectrica,
    }):
      this.potencialHidrogeno = potencialHidrogeno ?? 0,
      this.oxigenoDisuelto = oxigenoDisuelto ?? 0,
      this.conductividadElectrica = conductividadElectrica ?? 0,
      super(id, temperatura);

  @override
  Plantas copyWith({
    double? temperatura, double? potencialHidrogeno,
    double? oxigenoDisuelto, double?conductividadElectrica,
  }) {
    return Plantas(
      id: id,
      temperatura: temperatura ?? this.temperatura,
      potencialHidrogeno: potencialHidrogeno ?? this.potencialHidrogeno,
      oxigenoDisuelto: oxigenoDisuelto ?? this.oxigenoDisuelto,
      conductividadElectrica: conductividadElectrica ?? this.conductividadElectrica,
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
    return 'Plantas{ id: $id, temperatura: $temperatura, potencialHidrogeno: $potencialHidrogeno, oxigenoDisuelto: $oxigenoDisuelto, conductividadElectrica: $conductividadElectrica }';
  }

  @override
  PlantasEntity toEntity() {
    // TODO: implement toEntity
    return PlantasEntity(
      id:id,
      temperatura: temperatura,
      potencialHidrogeno: potencialHidrogeno,
      oxigenoDisuelto: oxigenoDisuelto,
      conductividadElectrica: conductividadElectrica,
    );
  }
  
  static Plantas fromEntity(PlantasEntity entity) {
    // TODO: implement fromEntity
    return Plantas(
        id: entity.id,
        temperatura: entity.temperatura,
        potencialHidrogeno: entity.potencialHidrogeno,
        oxigenoDisuelto: entity.oxigenoDisuelto,
        conductividadElectrica: entity.conductividadElectrica
    );
  }




}