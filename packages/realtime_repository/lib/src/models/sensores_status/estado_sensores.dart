import 'package:realtime_repository/src/entities/sensor_status/estado_sensores_entity.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

class EstadoSensoresCollection extends GenericCollection{
  final String id;
  final bool? potencialHidrogenoPlanta;
  final bool? conductividadElectricaPlanta;
  final bool? oxigenoDisueltoPlanta;
  final bool? potencialHidrogenoTanque;
  final bool? conductividadElectricaTanque;
  final bool? temperaturaInvernadero;
  final bool? rgbInvernadero;
  final String? mensaje;
  final Timestamp? timestamp;

  EstadoSensoresCollection({
    String? id,
    bool? potencialHidrogenoPlanta,
    bool? conductividadElectricaPlanta,
    bool? oxigenoDisueltoPlanta,
    bool? potencialHidrogenoTanque,
    bool? conductividadElectricaTanque,
    bool? temperaturaInvernadero,
    bool? rgbInvernadero,
    String? mensaje,
    Timestamp? timestamp,
  }):
    this.id = id?? Uuid().v4(),
    this.potencialHidrogenoPlanta = potencialHidrogenoPlanta ?? true,
    this.conductividadElectricaPlanta = conductividadElectricaPlanta ?? true,
    this.oxigenoDisueltoPlanta = oxigenoDisueltoPlanta ?? true,
    this.potencialHidrogenoTanque = potencialHidrogenoTanque ?? true,
    this.conductividadElectricaTanque = conductividadElectricaTanque ?? true,
    this.temperaturaInvernadero = temperaturaInvernadero ?? true,
    this.rgbInvernadero = rgbInvernadero ?? true,
    this.mensaje = mensaje ?? '',
    this.timestamp = timestamp ?? Timestamp.now();

  EstadoSensoresCollection copywith({
    String? id,
    bool? potencialHidrogenoPlanta,
    bool? conductividadElectricaPlanta,
    bool? oxigenoDisueltoPlanta,
    bool? potencialHidrogenoTanque,
    bool? conductividadElectricaTanque,
    bool? temperaturaInvernadero,
    bool? rgbInvernadero,
    String? mensaje,
    Timestamp? timestamp,
  }) {
    return EstadoSensoresCollection(
      id: id,
      potencialHidrogenoPlanta: potencialHidrogenoPlanta ?? this.potencialHidrogenoPlanta,
      conductividadElectricaPlanta: conductividadElectricaPlanta ?? this.conductividadElectricaPlanta,
      oxigenoDisueltoPlanta: oxigenoDisueltoPlanta ?? this.oxigenoDisueltoPlanta,
      potencialHidrogenoTanque: potencialHidrogenoTanque ?? this.potencialHidrogenoTanque,
      conductividadElectricaTanque: conductividadElectricaTanque ?? this.conductividadElectricaTanque,
      temperaturaInvernadero: temperaturaInvernadero ?? this.temperaturaInvernadero,
      rgbInvernadero: rgbInvernadero ?? this.rgbInvernadero,
      mensaje: mensaje ?? this.mensaje,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  int get hashCode {
    return id.hashCode ^
    potencialHidrogenoPlanta.hashCode ^
    conductividadElectricaPlanta.hashCode ^
    oxigenoDisueltoPlanta.hashCode ^
    potencialHidrogenoTanque.hashCode ^
    conductividadElectricaTanque.hashCode ^
    temperaturaInvernadero.hashCode ^
    rgbInvernadero.hashCode ^
    mensaje.hashCode ^
    timestamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || other is EstadoSensoresCollection &&
        runtimeType == other.runtimeType &&
        id == other.id &&
        potencialHidrogenoPlanta == other.potencialHidrogenoPlanta &&
        conductividadElectricaPlanta == other.conductividadElectricaPlanta &&
        oxigenoDisueltoPlanta == other.oxigenoDisueltoPlanta &&
        potencialHidrogenoTanque == other.potencialHidrogenoTanque &&
        conductividadElectricaTanque == other.conductividadElectricaTanque &&
        temperaturaInvernadero == other.temperaturaInvernadero &&
        rgbInvernadero == other.rgbInvernadero &&
        mensaje == other.mensaje &&
        timestamp == other.timestamp;
  }

  @override
  List<Object?> get props => [id, potencialHidrogenoPlanta, conductividadElectricaPlanta, oxigenoDisueltoPlanta, potencialHidrogenoTanque, conductividadElectricaTanque, temperaturaInvernadero, rgbInvernadero, mensaje, timestamp];

  @override
  String toString() {
    return 'EstadoSensoresCollection { id: $id, potencialHidrogenoPlanta: $potencialHidrogenoPlanta, conductividadElectricaPlanta: $conductividadElectricaPlanta, oxigenoDisueltoPlanta: $oxigenoDisueltoPlanta, potencialHidrogenoTanque: $potencialHidrogenoTanque, conductividadElectricaTanque: $conductividadElectricaTanque, temperaturaInvernadero: $temperaturaInvernadero, rgbInvernadero: $rgbInvernadero, mensaje: $mensaje, timestamp: $timestamp }';
  }

  @override
  EstadoSensoresEntity toEntity() {
    return EstadoSensoresEntity(
      id: id,
      potencialHidrogenoPlanta: potencialHidrogenoPlanta,
      conductividadElectricaPlanta: conductividadElectricaPlanta,
      oxigenoDisueltoPlanta: oxigenoDisueltoPlanta,
      potencialHidrogenoTanque: potencialHidrogenoTanque,
      conductividadElectricaTanque: conductividadElectricaTanque,
      temperaturaInvernadero: temperaturaInvernadero,
      rgbInvernadero: rgbInvernadero,
      mensaje: mensaje,
      timestamp: timestamp,
    );
  }

  @override
  GenericCollection copyWith() {
    // TODO: implement copyWith
    throw UnimplementedError();
  }
}