
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';
import 'package:realtime_repository/src/entities/entities.dart';

abstract class SensoresEntity extends GenericEntity{
  final String id;
  final double? temperatura;

  SensoresEntity({String? id, double? temperatura}):
      this.id = id ?? Uuid().v4(),
      this.temperatura = temperatura ?? -1;


  Map<String,Object?> toJson(){
    return{
      'id': this.id,
      'temperatura': this.temperatura,
    };
  }

  static  fromJson(Map<String, Object> json){
    return SensoresEntity;
  }
  static  fromSnapshot(DocumentSnapshot snap) {
   return SensoresEntity;
  }

  Map<String,Object?> toDocument();

}