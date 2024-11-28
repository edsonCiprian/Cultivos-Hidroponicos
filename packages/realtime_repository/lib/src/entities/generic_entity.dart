
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

abstract class GenericEntity extends Equatable{
  final String id;


  GenericEntity({String? id, bool? temperatura}):
        this.id = id ?? Uuid().v4();


  Map<String,Object?> toJson(){
    return{
      'id': this.id,
    };
  }

  static  fromJson(Map<String, Object> json){
    return GenericEntity;
  }
  static  fromSnapshot(DocumentSnapshot snap) {
    return GenericEntity;
  }

  Map<String,Object?> toDocument();

}




