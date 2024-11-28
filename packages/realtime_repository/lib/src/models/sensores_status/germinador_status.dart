import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:realtime_repository/src/models/sensores_status/sensores_status.dart';
import '../../entities/sensor_status/germinador_status_entity.dart';


@immutable
class GerminadorStatus extends SensoresStatus{
  //Atributos
  final bool ds18b;
  final bool luz;
  final Timestamp timeStamp;

  GerminadorStatus({
    String? id,
    bool? ds18b,
    bool? luz,
    bool? temperatura,
    Timestamp? timeStamp,
  }): this.ds18b = ds18b ?? false,
        this.luz = luz ?? false,
        this.timeStamp = timeStamp ?? Timestamp.now(),
        super(id:id,temperatura: temperatura);
  // final String? co2;

  GerminadorStatus copyWith({
    bool? ds18b, bool? luz, bool? temperatura,Timestamp? timeStamp,
  }){
    return GerminadorStatus(
      id: id,
      ds18b: ds18b ?? this.ds18b,
      luz: luz ?? this.luz,
      temperatura: temperatura ?? this.temperatura,
      timeStamp: timeStamp ?? this.timeStamp,
    );
  }


  @override
  // TODO: implement hashCode
  int get hashCode {
    return ds18b.hashCode ^
    luz.hashCode  ^
    temperatura.hashCode ^
    timeStamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other)||
        other is GerminadorStatus &&
            runtimeType == other.runtimeType &&
            ds18b == other.ds18b &&
            luz == other.luz &&
            temperatura == other.temperatura &&
            timeStamp == other.timeStamp;
  }


  @override
  String toString() {
    return 'GerminadorStatus{ id: $id, ds18b: $ds18b, luz: $luz, temperatura: $temperatura, timeStamp: $timeStamp }';
  }

  GerminadorStatusEntity toEntity(){
    return GerminadorStatusEntity(
      id: id,
      ds18b: ds18b,
      luz: luz,
      temperatura: temperatura,
      timeStamp: timeStamp,
    );
  }

  static GerminadorStatus fromEntity(GerminadorStatusEntity entity){
    // print("FromEnity-: ${entity}");
    return GerminadorStatus(
      id: entity.id,
      ds18b: entity.ds18b,
      luz: entity.luz,
      temperatura: entity.temperatura,
      timeStamp: entity.timeStamp,
    );
  }
}