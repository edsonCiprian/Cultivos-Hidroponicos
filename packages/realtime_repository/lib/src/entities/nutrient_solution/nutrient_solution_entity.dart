

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

class NutrientSolutionCapacity extends Equatable{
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


}

class NutrientSolutionEntity extends GenericEntity{
  //Atributos
  final String id;
  final NutrientSolutionCapacity? acidoCitrico;
  final NutrientSolutionCapacity? acidoFosforico;
  final NutrientSolutionCapacity? solucionA;
  final NutrientSolutionCapacity? solucionB;
  final NutrientSolutionCapacity? solucionC;
  final Timestamp timeStamp;

  // final String? co2;

  NutrientSolutionEntity({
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


  static NutrientSolutionEntity empty = NutrientSolutionEntity(id: '');
  bool get isEmpty => this!= NutrientSolutionEntity.empty;
  bool get isNotEmpty => this != NutrientSolutionEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id':this.id,
      'acidoCitrico': this.acidoCitrico,
      'acidoFosforico': this.acidoFosforico,
      'solucionA' : this.solucionA,
      'solucionB': this.solucionB,
      'solucionC': this.solucionC,
      'timeStamp': this.timeStamp,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, acidoCitrico, acidoFosforico, solucionA, solucionB, solucionC,timeStamp];


  @override
  String toString() {
    return 'NutrientSolutionEntity { id: $id, acidoCitrico: $acidoCitrico, acidoFosforico: $acidoFosforico, solucionA: $solucionA, solucionB: $solucionB,'
        'solucionC: $solucionC, timeStamp: $timeStamp }';
  }


  static NutrientSolutionEntity fromJson(Map<String, Object> json) {
    return NutrientSolutionEntity(
      id: json['id'] as String,
      acidoCitrico: json['acidoCitrico'] as NutrientSolutionCapacity,
      acidoFosforico: json['acidoFosforico'] as NutrientSolutionCapacity,
      solucionA: json['solucionA'] as NutrientSolutionCapacity,
      solucionB: json['solucionB'] as NutrientSolutionCapacity,
      solucionC: json['solucionC'] as NutrientSolutionCapacity,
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
        acidoCitrico: (NutrientSolutionCapacity.fromJson(data['acidoCitrico'])),
        acidoFosforico: (NutrientSolutionCapacity.fromJson(data['acidoFosforico'])),
        solucionA: (NutrientSolutionCapacity.fromJson(data['solucionA'])),
        solucionB: (NutrientSolutionCapacity.fromJson(data['solucionB'])),
        solucionC: (NutrientSolutionCapacity.fromJson(data['solucionC'])),
        timeStamp: data['timeStamp'] as Timestamp,

      );
    }

  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'acidoCitrico': acidoCitrico,
      'acidoFosforico': acidoFosforico,
      'solucionA': solucionA,
      'solucionB': solucionB,
      'solucionC': solucionC,
      'timeStamp': timeStamp,
    };
  }

  Map<String, Object?> toFBDocument() {
    return {
      'id': id,
      'acidoCitrico': acidoCitrico!.toDocument(),
      'acidoFosforico': acidoFosforico!.toDocument(),
      'solucionA': solucionA!.toDocument(),
      'solucionB': solucionB!.toDocument(),
      'solucionC': solucionC!.toDocument(),
      'timeStamp': timeStamp,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}

