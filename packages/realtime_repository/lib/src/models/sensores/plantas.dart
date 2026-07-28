import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:uuid/uuid.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Plantas extends SensoresInvernadero{
  final double? potencialHidrogeno;
  final double? oxigenoDisuelto;
  final double? conductividadElectrica;
  final bool? estadoPlanta;
  final Timestamp? timestamp;

  Plantas({
    String? id,
    double? temperatura,
    double? potencialHidrogeno,
    double? oxigenoDisuelto,
    double? conductividadElectrica,
    bool? estadoPlanta, // true: valores correctos/false:valores a corregir
    Timestamp? timestamp
    }):
      this.potencialHidrogeno = potencialHidrogeno ?? 0,
      this.oxigenoDisuelto = oxigenoDisuelto ?? 0,
      this.conductividadElectrica = conductividadElectrica ?? 0,
      this.estadoPlanta = estadoPlanta ?? true,
      this.timestamp = timestamp ?? Timestamp.now(),
      super(id, temperatura);

  @override
  Plantas copyWith({
    double? temperatura,
    double? potencialHidrogeno,
    double? oxigenoDisuelto,
    double?conductividadElectrica,
    bool? estadoPlanta,
    Timestamp? timestamp
  }) {
    return Plantas(
      id: id,
      temperatura: temperatura ?? this.temperatura,
      potencialHidrogeno: potencialHidrogeno ?? this.potencialHidrogeno,
      oxigenoDisuelto: oxigenoDisuelto ?? this.oxigenoDisuelto,
      conductividadElectrica: conductividadElectrica ?? this.conductividadElectrica,
      estadoPlanta: estadoPlanta ?? this.estadoPlanta,
      timestamp: timestamp ?? this.timestamp
    );
  }

  factory Plantas.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Plantas(
      id: doc.id,
      temperatura: data['temperatura'],
      potencialHidrogeno: data['potencialHidrogeno'],
      oxigenoDisuelto: data['oxigenoDisuelto'],
      conductividadElectrica: data['conductividadElectrica'],
      estadoPlanta: data['estadoPlanta'],
      timestamp: data['timestamp']
    );
  }

  @override
  // TODO: implement hashCode
  int get hashCode {
   return temperatura.hashCode^
          potencialHidrogeno.hashCode^
          oxigenoDisuelto.hashCode^
          conductividadElectrica.hashCode^
          estadoPlanta.hashCode^
          timestamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other) || other is Plantas &&
      runtimeType == other.runtimeType &&
      temperatura == other.temperatura &&
      potencialHidrogeno == other.potencialHidrogeno &&
      oxigenoDisuelto == other.oxigenoDisuelto &&
      conductividadElectrica == other.conductividadElectrica &&
      estadoPlanta == other.estadoPlanta &&
      timestamp == other.timestamp;
  }

  @override
  String toString() {
    return 'Plantas{ id: $id, temperatura: $temperatura, potencialHidrogeno: $potencialHidrogeno, oxigenoDisuelto: $oxigenoDisuelto, conductividadElectrica: $conductividadElectrica , estadoPlanta: $estadoPlanta, timestamp: $timestamp }';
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
      estadoPlanta: estadoPlanta,
      timestamp: timestamp
    );
  }
  
  static Plantas fromEntity(PlantasEntity entity) {
    // TODO: implement fromEntity
    return Plantas(
        id: entity.id,
        temperatura: entity.temperatura,
        potencialHidrogeno: entity.potencialHidrogeno,
        oxigenoDisuelto: entity.oxigenoDisuelto,
        conductividadElectrica: entity.conductividadElectrica,
        estadoPlanta: entity.estadoPlanta,
        timestamp: entity.timestamp
    );
  }
}