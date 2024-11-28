

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';



@immutable
class NutrientSolutionCollection extends GenericCollection{
  //Atributos
  final String id;
  final NutrientSolutionCapacity? acidoCitrico;
  final NutrientSolutionCapacity? acidoFosforico;
  final NutrientSolutionCapacity? solucionA;
  final NutrientSolutionCapacity? solucionB;
  final NutrientSolutionCapacity? solucionC;
  final Timestamp timeStamp;
  // final String? co2;

  NutrientSolutionCollection({
    String? id,
    NutrientSolutionCapacity? acidoCitrico,
    NutrientSolutionCapacity? acidoFosforico,
    NutrientSolutionCapacity? solucionA,
    NutrientSolutionCapacity? solucionB,
    NutrientSolutionCapacity? solucionC,
    Timestamp? timeStamp,
  }):   this.id = id?? Uuid().v4(),
        this.acidoCitrico = acidoCitrico,
        this.acidoFosforico = acidoFosforico,
        this.solucionA = solucionA,
        this.solucionB = solucionB,
        this.solucionC = solucionC,
        this.timeStamp = timeStamp ?? Timestamp.now();


  NutrientSolutionCollection copyWith({
    String? id,
    NutrientSolutionCapacity? acidoCitrico,
    NutrientSolutionCapacity? acidoFosforico,
    NutrientSolutionCapacity? solucionA,
    NutrientSolutionCapacity? solucionB,
    NutrientSolutionCapacity? solucionC,
    Timestamp ? timestamp,
  }){
    return NutrientSolutionCollection(
        id: id,
        acidoCitrico: acidoCitrico?? this.acidoCitrico,
        acidoFosforico: acidoFosforico?? this.acidoFosforico,
        solucionA: solucionA?? this.solucionA,
        solucionB: solucionB?? this.solucionB,
        solucionC: solucionC?? this.solucionC,
        timeStamp: timestamp?? this.timeStamp,
    );
  }

  int get hashCode {
    return acidoCitrico.hashCode ^
    acidoFosforico.hashCode  ^
    solucionA.hashCode ^
    solucionB.hashCode^
    solucionC.hashCode^
    timeStamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other)||
        other is NutrientSolutionCollection &&
            runtimeType == other.runtimeType &&
            acidoCitrico == other.acidoCitrico &&
            acidoFosforico == other.acidoFosforico &&
            solucionA == other.solucionA &&
            solucionB == other.solucionB &&
            solucionC == other.solucionC &&
            timeStamp == other.timeStamp;
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, acidoCitrico, acidoFosforico, solucionA, solucionB, solucionC];


  @override
  String toString() {
    return 'NutrientSolutionCollection { id: $id, acidoCitrico: $acidoCitrico, acidoFosforico: $acidoFosforico, solucionA: $solucionA, solucionB: $solucionB,'
        'solucionC: $solucionC, timeStamp: $timeStamp}';
  }

  @override
  NutrientSolutionEntity toEntity(){
    return NutrientSolutionEntity(
      id: id,
      acidoCitrico: acidoCitrico,
      acidoFosforico: acidoFosforico,
      solucionA: solucionA,
      solucionB: solucionB,
      solucionC: solucionC,
      timeStamp: timeStamp,
    );
  }
  @override
  static NutrientSolutionCollection fromEntity(NutrientSolutionEntity entity){
    // print("FromEnity-: ${entity}");
    return NutrientSolutionCollection(
      id: entity.id,
      acidoCitrico: entity.acidoCitrico,
      acidoFosforico: entity.acidoFosforico,
      solucionA: entity.solucionA,
      solucionB: entity.solucionB,
      solucionC: entity.solucionC,
      timeStamp: entity.timeStamp,
    );
  }

}