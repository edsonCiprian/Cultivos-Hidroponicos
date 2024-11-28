

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/realtime_repository.dart';


class PlantasStatusEntity extends SensoresStatusEntity{
  //Atributos
  final bool ? conductividadElectrica;
  final bool? oxigenoDisuelto;
  final bool? potencialHidrogeno;
  final Timestamp timeStamp;

  // final String? co2;

  PlantasStatusEntity({
    String? id,
    bool? conductividadElectrica,
    bool? oxigenoDisuelto,
    bool? potencialHidrogeno,
    bool? temperatura,
    Timestamp? timeStamp,
  }): this.conductividadElectrica = conductividadElectrica ?? false,
        this.oxigenoDisuelto = oxigenoDisuelto ?? false,
        this.potencialHidrogeno = potencialHidrogeno?? false,
        this.timeStamp = timeStamp ?? Timestamp.now(),
        super(id: id,temperatura: temperatura);

  static PlantasStatusEntity empty = PlantasStatusEntity(id: '');
  bool get isEmpty => this!= PlantasStatusEntity.empty;
  bool get isNotEmpty => this != PlantasStatusEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'conductividadElectrica': this.conductividadElectrica,
      'oxigenoDisuelto' : this.oxigenoDisuelto,
      'potencialHidrogeno': this.potencialHidrogeno,
      'temperatura': this.temperatura,
      'timeStamp': this.timeStamp,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, conductividadElectrica, oxigenoDisuelto, potencialHidrogeno, temperatura, timeStamp];


  @override
  String toString() {
    return 'PlantasStatusEntity { id: $id, conductividadElectrica: $conductividadElectrica, oxigenoDisuelto: $oxigenoDisuelto, potencialHidrogeno: $potencialHidrogeno, temperatura: $temperatura, timeStamp: $timeStamp}';
  }


  static PlantasStatusEntity fromJson(Map<String, Object> json) {
    return PlantasStatusEntity(
      id: json['id'] as String,
      conductividadElectrica: json['conductividadElectrica'] as bool,
      oxigenoDisuelto: json['oxigenoDisuelto'] as bool,
      potencialHidrogeno: json['potencialHidrogeno'] as bool,
      temperatura: json['temperatura'] as bool,
      timeStamp: json['timeStamp'] as Timestamp,
    );
  }

  static PlantasStatusEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){
      return  throw Exception();
    }
    else{
      return PlantasStatusEntity(
        id: data['id'] ,
        conductividadElectrica: (data['conductividadElectrica']),
        oxigenoDisuelto: (data['oxigenoDisuelto']),
        potencialHidrogeno: (data['potencialHidrogeno']),
        temperatura: (data['temperatura']),
        timeStamp: data['timeStamp'] as Timestamp,

      );
    }

  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'conductividadElectrica': conductividadElectrica,
      'oxigenoDisuelto': oxigenoDisuelto,
      'potencialHidrogeno': potencialHidrogeno,
      'temperatura': temperatura,
      'timeStamp': timeStamp,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}