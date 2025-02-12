import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class InvernaderoEntity extends GenericEntity{
  final String id;
  final String? temperatura;
  final String? humendad;
  final String? dew;
  final String? rgb;
  final String? lux;
  final Timestamp? timestamp;

  InvernaderoEntity({
    String? id,
    String? temperatura,
    String? humendad,
    String? dew,
    String? rgb,
    String? lux,
    Timestamp? timestamp,
  }):
    this.id = id ?? '',
    this.temperatura = temperatura ?? '',
    this.humendad = humendad ?? '',
    this.dew = dew ?? '',
    this.rgb = rgb ?? '',
    this.lux = lux ?? '',
    this.timestamp = timestamp ?? Timestamp.now();

  static InvernaderoEntity empty = InvernaderoEntity(id: '');
  bool get isEmpty => this != InvernaderoEntity.empty;
  bool get isNotEmpty => this != InvernaderoEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'temperatura': this.temperatura,
      'humendad': this.humendad,
      'dew': this.dew,
      'rgb': this.rgb,
      'lux': this.lux,
      'timestamp': this.timestamp
    };
  }

  @override
  List<Object?> get props => [id, temperatura, humendad, dew, rgb, lux, timestamp];

  @override
  String toString(){
    return 'InvernaderoEntity { id: $id, temperatura: $temperatura, humendad: $humendad, dew: $dew, rgb: $rgb, lux: $lux,timestamp: $timestamp }';
  }

  static InvernaderoEntity fromJson(Map<String, Object> json) {
    return InvernaderoEntity(
      id: json['id'] as String,
      temperatura: json['temperatura'] as String,
      humendad: json['humendad'] as String,
      dew: json['dew'] as String,
      rgb: json['rgb'] as String,
      lux: json['lux'] as String,
      timestamp: json['timestamp'] as Timestamp
    );
  }

  static InvernaderoEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;
    if(data == null) {
      return throw Exception();
    } else {
      return InvernaderoEntity(
        id: data['id'] as String,
        temperatura: data['temperatura'] as String,
        humendad: data['humendad'] as String,
        dew: data['dew'] as String,
        rgb: data['rgb'] as String,
        lux: data['lux'] as String,
        timestamp: data['timestamp'] as Timestamp
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'temperatura': temperatura,
      'humendad': humendad,
      'dew': dew,
      'rgb': rgb,
      'lux': lux,
      'timestamp': timestamp
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}