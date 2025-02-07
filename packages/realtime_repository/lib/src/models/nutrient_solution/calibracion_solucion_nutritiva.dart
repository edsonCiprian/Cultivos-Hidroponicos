import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/entities/nutrient_solution/calibracion_solucion_nutritiva.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:uuid/uuid.dart';

@immutable
class CalibracionSolucionNutritivaCollection extends GenericCollection{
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
  final Timestamp timeStamp;

  CalibracionSolucionNutritivaCollection({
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
    Timestamp? timeStamp,
  }):
    this.id = id ?? Uuid().v4(),
    this.idTanque = idTanque,
    this.cambioPH = cambioPH,
    this.cambioCE = cambioCE,
    this.cambioTemperatura = cambioTemperatura,
    this.cambioOD = cambioOD,
    this.cambioSolucionA = cambioSolucionA,
    this.cambioSolucionB = cambioSolucionB,
    this.cambioSolucionC = cambioSolucionC,
    this.cambioAcidoCitrico = cambioAcidoCitrico,
    this.cambioAcidoFosforico = cambioAcidoFosforico,
    this.timeStamp = timeStamp ?? Timestamp.now();

  CalibracionSolucionNutritivaCollection copyWith({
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
    Timestamp? timeStamp,
  }){
    return CalibracionSolucionNutritivaCollection(
      id: id,
      idTanque: idTanque ?? this.idTanque,
      cambioPH: cambioPH ?? this.cambioPH,
      cambioCE: cambioCE ?? this.cambioCE,
      cambioTemperatura: cambioTemperatura ?? this.cambioTemperatura,
      cambioOD: cambioOD ?? this.cambioOD,
      cambioSolucionA: cambioSolucionA ?? this.cambioSolucionA,
      cambioSolucionB: cambioSolucionB ?? this.cambioSolucionB,
      cambioSolucionC: cambioSolucionC ?? this.cambioSolucionC,
      cambioAcidoCitrico: cambioAcidoCitrico ?? this.cambioAcidoCitrico,
      cambioAcidoFosforico: cambioAcidoFosforico ?? this.cambioAcidoFosforico,
      timeStamp: timeStamp ?? this.timeStamp
    );
  }

  int get hashCode {
    return idTanque.hashCode ^
    cambioPH.hashCode ^
    cambioCE.hashCode ^
    cambioTemperatura.hashCode ^
    cambioOD.hashCode ^
    cambioSolucionA.hashCode ^
    cambioSolucionB.hashCode ^
    cambioSolucionC.hashCode ^
    cambioAcidoCitrico.hashCode ^
    cambioAcidoFosforico.hashCode ^
    timeStamp.hashCode;
  }

  @override
  List<Object?> get props => [id, idTanque, cambioPH, cambioCE, cambioTemperatura, cambioOD, cambioSolucionA, cambioSolucionB, cambioSolucionC, cambioAcidoCitrico, cambioAcidoFosforico];

  @override
  String toString() {
    return 'CalibracionSolucionNutritivaCollection { id: $id, idTanque: $idTanque, cambioPH: $cambioPH, cambioCE: $cambioCE, cambioTemperatura: $cambioTemperatura, cambioOD: $cambioOD, cambioSolucionA: $cambioSolucionA, cambioSolucionB: $cambioSolucionB, cambioSolucionC: $cambioSolucionC, cambioAcidoCitrico: $cambioAcidoCitrico, cambioAcidoFosforico: $cambioAcidoFosforico }';
  }

  @override
  CalibracionSolucionNutritivaEntity toEntity(){
    return CalibracionSolucionNutritivaEntity(
      id: id,
      idTanque: idTanque,
      cambioPH: cambioPH,
      cambioCE: cambioCE,
      cambioTemperatura: cambioTemperatura,
      cambioOD: cambioOD,
      cambioSolucionA: cambioSolucionA,
      cambioSolucionB: cambioSolucionB,
      cambioSolucionC: cambioSolucionC,
      cambioAcidoCitrico: cambioAcidoCitrico,
      cambioAcidoFosforico: cambioAcidoFosforico,
      timestamp: timeStamp
    );
  }
}