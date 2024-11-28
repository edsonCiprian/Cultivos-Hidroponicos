
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

import '../../entities/sensor_status/sensores_status_entity.dart';


abstract class SensoresStatus extends GenericCollection{
  final String id;
  final bool temperatura;
  // final String timeStamp;
  SensoresStatus({
    String? id,
    bool? temperatura,
    // String? timeStamp
  }): this.temperatura = temperatura??false,
  // this.timeStamp = timeStamp ?? '0',
        this.id =id ?? Uuid().v4();

  SensoresStatus copyWith();
  SensoresStatusEntity toEntity();
/*fromEntity(SensoresEntity entity){
    return Sensores;
  }*/


}


