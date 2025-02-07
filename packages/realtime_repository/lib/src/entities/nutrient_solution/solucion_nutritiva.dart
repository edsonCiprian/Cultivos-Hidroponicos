

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

/*class NutrientSolutionCapacity extends Equatable{
  final double ? capacidad;
  final double ? solucionRestante;

  const NutrientSolutionCapacity({
    double? capacidad,
    double? solucionRestante,
  }):this.capacidad = capacidad ?? 0,
        this.solucionRestante = solucionRestante ?? 0;

  Map<String,dynamic> toJson(){
    return{
      'capacidad': this.capacidad,
      'solucionRestante': this.solucionRestante,
    };
  }
  static  const empty =  NutrientSolutionCapacity(capacidad: 0, solucionRestante: 0);
  bool get isEmpty => this !=SensorSettingRange.empty;
  bool get isNotEmpty => this != SensorSettingRange.empty;
  static NutrientSolutionCapacity fromJson(Map<String,dynamic> sensorMap){
    return NutrientSolutionCapacity(
      capacidad : double.tryParse(sensorMap['capacidad'].toString()),
      solucionRestante : double.tryParse(sensorMap['solucionRestante'].toString()),
    );
  }

  Map<String, Object?> toDocument(){
    return {
      'capacidad': capacidad,
      'solucionRestante': solucionRestante,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [capacidad, solucionRestante];


}*/

class NutrientSolutionEntity extends GenericEntity{
  //Atributos
  final String id;
  final double? cantidadAcidoCitrico;
  final double? cantidadAcidoFosforico;
  final double? cantidadSolucionA;
  final double? cantidadSolucionB;
  final double? cantidadSolucionC;
  final Timestamp timeStamp;

  // final String? co2;

  NutrientSolutionEntity({
    String? id,
    double? cantidadAcidoCitrico,
    double? cantidadAcidoFosforico,
    //solucion alcalina a usar
    double? cantidadSolucionA,
    double? cantidadSolucionB,
    double? cantidadSolucionC,
    Timestamp? timeStamp,
  }):   this.id = id?? Uuid().v4(),
        this.cantidadAcidoCitrico = cantidadAcidoCitrico ?? 0,
        this.cantidadAcidoFosforico = cantidadAcidoFosforico ?? 0,
        this.cantidadSolucionA = cantidadSolucionA ?? 0,
        this.cantidadSolucionB = cantidadSolucionB ?? 0,
        this.cantidadSolucionC = cantidadSolucionC ?? 0,
        this.timeStamp = timeStamp ?? Timestamp.now();


  static NutrientSolutionEntity empty = NutrientSolutionEntity(id: '');
  bool get isEmpty => this!= NutrientSolutionEntity.empty;
  bool get isNotEmpty => this != NutrientSolutionEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id':this.id,
      'cantidadAcidoCitrico': this.cantidadAcidoCitrico,
      'cantidadAcidoFosforico': this.cantidadAcidoFosforico,
      'cantidadSolucionA': this.cantidadSolucionA,
      'cantidadSolucionB': this.cantidadSolucionB,
      'cantidadSolucionC': this.cantidadSolucionC,
      'timeStamp': this.timeStamp,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, cantidadAcidoCitrico, cantidadAcidoFosforico, cantidadSolucionA, cantidadSolucionB, cantidadSolucionC, timeStamp];


  @override
  String toString() {
    return 'NutrientSolutionEntity { id: $id, cantidadAcidoCitrico: $cantidadAcidoCitrico, cantidadAcidoFosforico: $cantidadAcidoFosforico, cantidadSolucionA: $cantidadSolucionA, cantidadSolucionB: $cantidadSolucionB,'
        'cantidadSolucionC: $cantidadSolucionC, timeStamp: $timeStamp }';
  }


  static NutrientSolutionEntity fromJson(Map<String, Object> json) {
    return NutrientSolutionEntity(
      id: json['id'] as String,
      cantidadAcidoCitrico: json['cantidadAcidoCitrico'] as double,
      cantidadAcidoFosforico: json['cantidadAcidoFosforico'] as double,
      cantidadSolucionA: json['cantidadSolucionA'] as double,
      cantidadSolucionB: json['cantidadSolucionB'] as double,
      cantidadSolucionC: json['cantidadSolucionC'] as double,
      timeStamp:  json['timeStamp'] as Timestamp,

    );
  }

  static NutrientSolutionEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){
      return  throw Exception();
    }
    else{
      return NutrientSolutionEntity(
        id: data['id'] ,
        cantidadAcidoCitrico: double.parse(data['cantidadAcidoCitrico'].toString()),
        cantidadAcidoFosforico: double.parse(data['cantidadAcidoFosforico'].toString()),
        cantidadSolucionA: (double.parse(data['cantidadSolucionA'].toString())),
        cantidadSolucionB: (double.parse(data['cantidadSolucionB'].toString())),
        cantidadSolucionC: (double.parse(data['cantidadSolucionC'].toString())),
        timeStamp: data['timeStamp'] as Timestamp,

      );
    }

  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'cantidadAcidoCitrico': cantidadAcidoCitrico,
      'cantidadAcidoFosforico': cantidadAcidoFosforico,
      'cantidadSolucionA': cantidadSolucionA,
      'cantidadSolucionB': cantidadSolucionB,
      'cantidadSolucionC': cantidadSolucionC,
      'timeStamp': timeStamp,
    };
  }

  Map<String, Object?> toFBDocument() {
    return {
      'id': id,
      'cantidadAcidoCitrico': cantidadAcidoCitrico,
      'cantidadAcidoFosforico': cantidadAcidoFosforico,
      'cantidadSolucionA': cantidadSolucionA,
      'cantidadSolucionB': cantidadSolucionB,
      'cantidadSolucionC': cantidadSolucionC,
      'timeStamp': timeStamp,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}

