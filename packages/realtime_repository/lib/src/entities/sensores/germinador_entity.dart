
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class GerminadorEntity extends SensoresEntity{
  //Atributos
  final double ? dew;
  final double? humedad;
  final String luminosidad;
  final String rgb;
  final double? tempMedio;
  final Timestamp timeStamp;

  // final String? co2;

  GerminadorEntity({
    String? id,
    double? dew,
    double? temperatura,
    double? humedad,
    String? luminosidad,
    String? rgb,
    double? tempMedio,
    Timestamp? timeStamp,
  }): this.dew = dew ?? 0,
        this.humedad = humedad ?? 0,
        this.luminosidad = luminosidad ?? '',
        this.rgb = rgb ?? '',
        this.tempMedio = tempMedio ?? 0,
        this.timeStamp = timeStamp ?? Timestamp.now(),
        super(id: id,temperatura: temperatura);

  static GerminadorEntity empty = GerminadorEntity(id: '');
  bool get isEmpty => this!= GerminadorEntity.empty;
  bool get isNotEmpty => this != GerminadorEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'temperatura': this.temperatura,
      'dew' : this.dew,
      'humedad': this.humedad,
      'luminosidad': this.luminosidad,
      'rgb': this.rgb,
      'tempMedio': this.tempMedio,
      'timeStamp': this.timeStamp,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, temperatura, dew, humedad, luminosidad, rgb, tempMedio,timeStamp];


  @override
  String toString() {
    return 'GerminadorEntity { id: $id, temperatura: $temperatura, dew: $dew, humedad: $humedad, luminosidad: $luminosidad, rgb:$rgb, tempMedio: $tempMedio, timeStamp: $timeStamp}';
  }


  static GerminadorEntity fromJson(Map<String, Object> json) {
    return GerminadorEntity(
      id: json['id'] as String,
      temperatura: json['temperatura'] as double,
      dew: json['dew'] as double,
      humedad: json['humedad'] as double,
      luminosidad: json['luminosidad'] as String?,
      rgb: json['rgb'] as String?,
      tempMedio:  json['tempMedio'] as double?,
      timeStamp: json['timeStamp'] as Timestamp,
    );
  }

  static GerminadorEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){
      return  throw Exception();
    }
    else{
      return GerminadorEntity(
        id: data['id'] ,
        temperatura: double.parse(data['temperatura'].toString()),
        dew: double.parse(data['dew'].toString()),
        humedad: double.parse(data['humedad'].toString()),
        luminosidad:  data['luminosidad'].toString(),
        rgb : data['rgb'],
        tempMedio: double.parse(data['tempMedio'].toString()),
        timeStamp: data['timeStamp'] as Timestamp,

      );
    }

  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'temperatura': temperatura,
      'dew': dew,
      'humedad': humedad,
      'luminosidad': luminosidad,
      'rgb': rgb,
      'tempMedio': tempMedio,
      'timeStamp': timeStamp,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}

