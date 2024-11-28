
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

abstract class SensoresStatusEntity extends GenericEntity{
  final String id;
  final bool? temperatura;

  SensoresStatusEntity({String? id, bool? temperatura}):
        this.id = id ?? Uuid().v4(),
        this.temperatura = temperatura ?? false;


  Map<String,Object?> toJson(){
    return{
      'id': this.id,
      'temperatura': this.temperatura,
    };
  }

  static  fromJson(Map<String, Object> json){
    return SensoresStatusEntity;
  }
  static  fromSnapshot(DocumentSnapshot snap) {
    return SensoresStatusEntity;
  }

  Map<String,Object?> toDocument();

}




