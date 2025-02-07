import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class CalibracionSolucionNutritivaEntity extends GenericEntity{
  final String id;
  final String? idTanque;
  final bool? cambioPH;
  final bool? cambioCE;
  final bool? cambioTemperatura;
  final bool? cambioOD;
  final bool? cambioSolucionA;
  final bool? cambioSolucionB;
  final bool? cambioSolucionC;
  final bool? cambioAcidoCitrico;
  final bool? cambioAcidoFosforico;
  final Timestamp timestamp;

  CalibracionSolucionNutritivaEntity({
    String? id,
    String? idTanque,
    bool? cambioPH,
    bool? cambioCE,
    bool? cambioTemperatura,
    bool? cambioOD,
    bool? cambioSolucionA,
    bool? cambioSolucionB,
    bool? cambioSolucionC,
    bool? cambioAcidoCitrico,
    bool? cambioAcidoFosforico,
    Timestamp? timestamp,
  }): this.id = id ?? '',
      this.idTanque = idTanque ?? '',
      this.cambioPH = cambioPH ?? false,
      this.cambioCE = cambioCE ?? false,
      this.cambioTemperatura = cambioTemperatura ?? false,
      this.cambioOD = cambioOD ?? false,
      this.cambioSolucionA = cambioSolucionA ?? false,
      this.cambioSolucionB = cambioSolucionB ?? false,
      this.cambioSolucionC = cambioSolucionC ?? false,
      this.cambioAcidoCitrico = cambioAcidoCitrico ?? false,
      this.cambioAcidoFosforico = cambioAcidoFosforico ?? false,
      this.timestamp = timestamp ?? Timestamp.now();

  static CalibracionSolucionNutritivaEntity empty = CalibracionSolucionNutritivaEntity(id: '');
  bool get isEmpty => this != CalibracionSolucionNutritivaEntity.empty;
  bool get isNotEmpty => this == CalibracionSolucionNutritivaEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'idTanque': this.idTanque,
      'cambioPH': this.cambioPH,
      'cambioCE': this.cambioCE,
      'cambioTemperatura': this.cambioTemperatura,
      'cambioOD': this.cambioOD,
      'cambioSolucionA': this.cambioSolucionA,
      'cambioSolucionB': this.cambioSolucionB,
      'cambioSolucionC': this.cambioSolucionC,
      'cambioAcidoCitrico': this.cambioAcidoCitrico,
      'cambioAcidoFosforico': this.cambioAcidoFosforico,
      'timestamp': this.timestamp
    };
  }
  @override
  List<Object?> get props => [id, idTanque, cambioPH, cambioCE, cambioTemperatura, cambioOD, cambioSolucionA, cambioSolucionB, cambioSolucionC, cambioAcidoCitrico, cambioAcidoFosforico, timestamp];

  @override
  String toString() {
    return 'CalibracionSolucionNutritivaEntity { id: $id, idTanque: $idTanque, cambioPH: $cambioPH, cambioCE: $cambioCE, cambioTemperatura: $cambioTemperatura, cambioOD: $cambioOD, '
        'cambioSolucionA: $cambioSolucionA, cambioSolucionB: $cambioSolucionB, cambioSolucionC: $cambioSolucionC, cambioAcidoCitrico: $cambioAcidoCitrico, cambioAcidoFosforico: $cambioAcidoFosforico, timestamp: $timestamp }';
  }

  static CalibracionSolucionNutritivaEntity fromJson(Map<String, Object> json) {
    return CalibracionSolucionNutritivaEntity(
      id: json['id'] as String,
      idTanque: json['idTanque'] as String,
      cambioPH: json['cambioPH'] as bool,
      cambioCE: json['cambioCE'] as bool,
      cambioTemperatura: json['cambioTemperatura'] as bool,
      cambioOD: json['cambioOD'] as bool,
      cambioSolucionA: json['cambioSolucionA'] as bool,
      cambioSolucionB: json['cambioSolucionB'] as bool,
      cambioSolucionC: json['cambioSolucionC'] as bool,
      cambioAcidoCitrico: json['cambioAcidoCitrico'] as bool,
      cambioAcidoFosforico: json['cambioAcidoFosforico'] as bool,
       timestamp: json['timestamp'] as Timestamp
    );
  }

  static CalibracionSolucionNutritivaEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){
      return  throw Exception();
    } else {
      return CalibracionSolucionNutritivaEntity(
        id: data['id'] as String,
        idTanque: data['idTanque'] as String,
        cambioPH: data['cambioPH'] as bool,
        cambioCE: data['cambioCE'] as bool,
        cambioTemperatura: data['cambioTemperatura'] as bool,
        cambioOD: data['cambioOD'] as bool,
        cambioSolucionA: data['cambioSolucionA'] as bool,
        cambioSolucionB: data['cambioSolucionB'] as bool,
        cambioSolucionC: data['cambioSolucionC'] as bool,
        cambioAcidoCitrico: data['cambioAcidoCitrico'] as bool,
        cambioAcidoFosforico: data['cambioAcidoFosforico'] as bool,
        timestamp: data['timestamp'] as Timestamp
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'idTanque': idTanque,
      'cambioPH': cambioPH,
      'cambioCE': cambioCE,
      'cambioTemperatura': cambioTemperatura,
      'cambioOD': cambioOD,
      'cambioSolucionA': cambioSolucionA,
      'cambioSolucionB': cambioSolucionB,
      'cambioSolucionC': cambioSolucionC,
      'cambioAcidoCitrico': cambioAcidoCitrico,
      'cambioAcidoFosforico': cambioAcidoFosforico,
      'timestamp': timestamp
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}
