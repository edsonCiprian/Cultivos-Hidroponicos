import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

class Tanque extends SensoresInvernadero{
  final double potencialHidrogeno;
  final double conductividadElectrica;
  final double? nivelAgua;
  final bool? estadoTanque;
  final Timestamp? timestamp;

  Tanque({
    String? id,
    double? temperatura,
    double? potencialHidrogeno,
    double? conductividadElectrica,
    double? nivelAgua,
    bool? estadoTanque,
    Timestamp? timestamp,
  }):
    this.potencialHidrogeno = potencialHidrogeno ?? 0,
    this.conductividadElectrica = conductividadElectrica ?? 0,
    this.nivelAgua = nivelAgua,
    this.estadoTanque = estadoTanque,
    this.timestamp = timestamp,
    super(id, temperatura);

  @override
  Tanque copyWith({
    double? temperatura,
    double? potencialHidrogeno,
    double? oxigenoDisuelto,
    double?conductividadElectrica,
    bool? estadoTanque,
    double? nivelAgua,
    Timestamp? timestamp,
  }) {
    return Tanque(
      id: id,
      temperatura: temperatura ?? this.temperatura,
      potencialHidrogeno: potencialHidrogeno ?? this.potencialHidrogeno,
      conductividadElectrica: conductividadElectrica ?? this.conductividadElectrica,
      nivelAgua: nivelAgua ?? this.nivelAgua,
      estadoTanque: estadoTanque ?? this.estadoTanque,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  // TODO: implement hashCode
  int get hashCode {
    return temperatura.hashCode^
    potencialHidrogeno.hashCode^
    conductividadElectrica.hashCode^
    nivelAgua.hashCode^
    estadoTanque.hashCode^
    timestamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other) || other is Tanque &&
        runtimeType == other.runtimeType &&
        temperatura == other.temperatura &&
        potencialHidrogeno == other.potencialHidrogeno &&
        conductividadElectrica == other.conductividadElectrica &&
        nivelAgua == other.nivelAgua &&
        estadoTanque == other.estadoTanque &&
        timestamp == other.timestamp;
  }

  @override
  String toString() {
    return 'Tanque{ id: $id, temperatura: $temperatura, potencialHidrogeno: $potencialHidrogeno, conductividadElectrica: $conductividadElectrica, nivelAgua: $nivelAgua, estadoTanque: $estadoTanque, timestamp: $timestamp }';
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