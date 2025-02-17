

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';



@immutable
class NutrientSolutionCollection extends GenericCollection{
  //Atributos
  final String id;
  final double? cantidadAcidoCitrico;
  final double? cantidadAcidoFosforico;
  final double? cantidadSolucionA;
  final double? cantidadSolucionB;
  final double? cantidadSolucionC;
  final Timestamp timeStamp;
  // final String? co2;

  NutrientSolutionCollection({
    String? id,
    double? cantidadAcidoCitrico,
    double? cantidadAcidoFosforico,
    double? cantidadSolucionA,
    double? cantidadSolucionB,
    double? cantidadSolucionC,
    Timestamp? timeStamp,
  }):   this.id = id?? Uuid().v4(),
        this.cantidadAcidoCitrico = cantidadAcidoCitrico,
        this.cantidadAcidoFosforico = cantidadAcidoFosforico,
        this.cantidadSolucionA = cantidadSolucionA,
        this.cantidadSolucionB = cantidadSolucionB,
        this.cantidadSolucionC = cantidadSolucionC,
        this.timeStamp = timeStamp ?? Timestamp.now();


  NutrientSolutionCollection copyWith({
    String? id,
    double? cantidadAcidoCitrico,
    double? cantidadAcidoFosforico,
    double? cantidadSolucionA,
    double? cantidadSolucionB,
    double? cantidadSolucionC,
    Timestamp ? timestamp,
  }){
    return NutrientSolutionCollection(
      id: id,
      cantidadAcidoCitrico: cantidadAcidoCitrico?? this.cantidadAcidoCitrico,
      cantidadAcidoFosforico: cantidadAcidoFosforico?? this.cantidadAcidoFosforico,
      cantidadSolucionA: cantidadSolucionA?? this.cantidadSolucionA,
      cantidadSolucionB: cantidadSolucionB?? this.cantidadSolucionB,
      cantidadSolucionC: cantidadSolucionC?? this.cantidadSolucionC,
      timeStamp: timestamp?? this.timeStamp,
    );
  }

  int get hashCode {
    return cantidadAcidoCitrico.hashCode ^
    cantidadAcidoFosforico.hashCode  ^
    cantidadSolucionA.hashCode ^
    cantidadSolucionB.hashCode^
    cantidadSolucionC.hashCode^
    timeStamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other)||
        other is NutrientSolutionCollection &&
            runtimeType == other.runtimeType &&
            cantidadAcidoCitrico == other.cantidadAcidoCitrico &&
            cantidadAcidoFosforico == other.cantidadAcidoFosforico &&
            cantidadSolucionA == other.cantidadSolucionA &&
            cantidadSolucionB == other.cantidadSolucionB &&
            cantidadSolucionC == other.cantidadSolucionC &&
            timeStamp == other.timeStamp;
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, cantidadAcidoCitrico, cantidadAcidoFosforico, cantidadSolucionA, cantidadSolucionB, cantidadSolucionC];


  @override
  String toString() {
    return 'NutrientSolutionCollection { id: $id, cantidadAcidoCitrico: $cantidadAcidoCitrico, cantidadAcidoFosforico: $cantidadAcidoFosforico, cantidadSolucionA: $cantidadSolucionA, cantidadSolucionB: $cantidadSolucionB,'
        'cantidadSolucionC: $cantidadSolucionC, timeStamp: $timeStamp}';
  }

  @override
  NutrientSolutionEntity toEntity(){
    return NutrientSolutionEntity(
      id: id,
      cantidadAcidoCitrico: cantidadAcidoCitrico,
      cantidadAcidoFosforico: cantidadAcidoFosforico,
      cantidadSolucionA: cantidadSolucionA,
      cantidadSolucionB: cantidadSolucionB,
      cantidadSolucionC: cantidadSolucionC,
      timeStamp: timeStamp,
    );
  }
  @override
  static NutrientSolutionCollection fromEntity(NutrientSolutionEntity entity){
    // print("FromEnity-: ${entity}");
    return NutrientSolutionCollection(
      id: entity.id,
      cantidadAcidoCitrico: entity.cantidadAcidoCitrico,
      cantidadAcidoFosforico: entity.cantidadAcidoFosforico,
      cantidadSolucionA: entity.cantidadSolucionA,
      cantidadSolucionB: entity.cantidadSolucionB,
      cantidadSolucionC: entity.cantidadSolucionC,
      timeStamp: entity.timeStamp,
    );
  }

}