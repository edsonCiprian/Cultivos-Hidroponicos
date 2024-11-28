

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/sensor_status/sensores_status_entity.dart';

class GerminadorStatusEntity extends SensoresStatusEntity{
  //Atributos
  final bool ? ds18b;
  final bool? luz;
  final Timestamp timeStamp;

  // final String? co2;

  GerminadorStatusEntity({
    String? id,
    bool? ds18b,
    bool? luz,
    bool? temperatura,
    Timestamp? timeStamp,
  }): this.ds18b = ds18b ?? false,
        this.luz = luz ?? false,
        this.timeStamp = timeStamp ?? Timestamp.now(),
        super(id: id,temperatura: temperatura);

  static GerminadorStatusEntity empty = GerminadorStatusEntity(id: '');
  bool get isEmpty => this!= GerminadorStatusEntity.empty;
  bool get isNotEmpty => this != GerminadorStatusEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'ds18b': this.ds18b,
      'luz' : this.luz,
      'temperatura': this.temperatura,
      'timeStamp': this.timeStamp,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, ds18b, luz, temperatura, timeStamp];


  @override
  String toString() {
    return 'GerminadorStatusEntity { id: $id, ds18b: $ds18b, luz: $luz, temperatura: $temperatura, timeStamp: $timeStamp}';
  }


  static GerminadorStatusEntity fromJson(Map<String, Object> json) {
    return GerminadorStatusEntity(
      id: json['id'] as String,
      ds18b: json['ds18b'] as bool,
      luz: json['luz'] as bool,
      temperatura: json['temperatura'] as bool,
      timeStamp: json['timeStamp'] as Timestamp,
    );
  }

  static GerminadorStatusEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){

      return  throw Exception();
    }
    else{
      return GerminadorStatusEntity(
        id: data['id'] ,
        ds18b: (data['ds18b']),
        luz: (data['luz']),
        temperatura: (data['temperatura']),
        timeStamp: data['timeStamp'] as Timestamp,

      );
    }

  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'ds18b': ds18b,
      'luz': luz,
      'temperatura': temperatura,
      'timeStamp': timeStamp,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}