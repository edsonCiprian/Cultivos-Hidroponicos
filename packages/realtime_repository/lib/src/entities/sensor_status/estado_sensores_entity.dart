import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/src/entities/entities.dart';
import 'package:uuid/uuid.dart';

class EstadoSensoresEntity extends GenericEntity{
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

  EstadoSensoresEntity({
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
    this.id = Uuid().v4(),
    this.potencialHidrogenoPlanta = potencialHidrogenoPlanta ?? false,
    this.conductividadElectricaPlanta = conductividadElectricaPlanta ?? false,
    this.oxigenoDisueltoPlanta = oxigenoDisueltoPlanta ?? false,
    this.potencialHidrogenoTanque = potencialHidrogenoTanque ?? false,
    this.conductividadElectricaTanque = conductividadElectricaTanque ?? false,
    this.temperaturaInvernadero = temperaturaInvernadero ?? false,
    this.rgbInvernadero = rgbInvernadero ?? false,
    this.mensaje = mensaje ?? '',
    this.timestamp = timestamp ?? Timestamp.now();

  static EstadoSensoresEntity empty = EstadoSensoresEntity(id: '');
  bool get isEmpty => this == EstadoSensoresEntity.empty;
  bool get isNotEmpty => this != EstadoSensoresEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'potencialHidrogenoPlanta': this.potencialHidrogenoPlanta,
      'conductividadElectricaPlanta': this.conductividadElectricaPlanta,
      'oxigenoDisueltoPlanta': this.oxigenoDisueltoPlanta,
      'potencialHidrogenoTanque': this.potencialHidrogenoTanque,
      'conductividadElectricaTanque': this.conductividadElectricaTanque,
      'temperaturaInvernadero': this.temperaturaInvernadero,
      'rgbInvernadero': this.rgbInvernadero,
      'mensaje': this.mensaje,
      'timestamp': this.timestamp,
    };
  }

  @override
  List<Object?> get props => [id, potencialHidrogenoPlanta, conductividadElectricaPlanta, oxigenoDisueltoPlanta, potencialHidrogenoTanque, conductividadElectricaTanque, temperaturaInvernadero, rgbInvernadero, mensaje, timestamp];

  @override
  String toString() {
    return 'EstadoSensoresEntity { id: $id, potencialHidrogenoPlanta: $potencialHidrogenoPlanta, conductividadElectricaPlanta: $conductividadElectricaPlanta, oxigenoDisueltoPlanta: $oxigenoDisueltoPlanta, potencialHidrogenoTanque: $potencialHidrogenoTanque, conductividadElectricaTanque: $conductividadElectricaTanque, temperaturaInvernadero: $temperaturaInvernadero, rgbInvernadero: $rgbInvernadero, mensaje: $mensaje, timestamp: $timestamp}';
  }

  static EstadoSensoresEntity fromJson(Map<String, Object> json) {
    return EstadoSensoresEntity(
      id: json['id'] as String,
        potencialHidrogenoPlanta: json['potencialHidrogenoPlanta'] as bool,
        conductividadElectricaPlanta: json['conductividadElectricaPlanta'] as bool,
        oxigenoDisueltoPlanta: json['oxigenoDisueltoPlanta'] as bool,
        potencialHidrogenoTanque: json['potencialHidrogenoTanque'] as bool,
        conductividadElectricaTanque: json['conductividadElectricaTanque'] as bool,
        temperaturaInvernadero: json['temperaturaInvernadero'] as bool,
        rgbInvernadero: json['rgbInvernadero'] as bool,
        mensaje: json['mensaje'] as String,
        timestamp: json['timestamp'] as Timestamp,
    );
  }

  static EstadoSensoresEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;
    if(data == null){
      return throw Exception();
    } else {
      return EstadoSensoresEntity(
        id: data['id'] as String,
        potencialHidrogenoPlanta: data['potencialHidrogenoPlanta'] as bool,
        conductividadElectricaPlanta: data['conductividadElectricaPlanta'] as bool,
        oxigenoDisueltoPlanta: data['oxigenoDisueltoPlanta'] as bool,
        potencialHidrogenoTanque: data['potencialHidrogenoTanque'] as bool,
        conductividadElectricaTanque: data['conductividadElectricaTanque'] as bool,
        temperaturaInvernadero: data['temperaturaInvernadero'] as bool,
        rgbInvernadero: data['rgbInvernadero'] as bool,
        mensaje: data['mensaje'] as String,
        timestamp: data['timestamp'] as Timestamp,
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'potencialHidrogenoPlanta': potencialHidrogenoPlanta,
      'conductividadElectricaPlanta': conductividadElectricaPlanta,
      'oxigenoDisueltoPlanta': oxigenoDisueltoPlanta,
      'potencialHidrogenoTanque': potencialHidrogenoTanque,
      'conductividadElectricaTanque': conductividadElectricaTanque,
      'temperaturaInvernadero': temperaturaInvernadero,
      'rgbInvernadero': rgbInvernadero,
      'mensaje': mensaje,
      'timestamp': timestamp,
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}