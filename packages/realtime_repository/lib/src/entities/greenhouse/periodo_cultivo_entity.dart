import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class PeriodoCultivoEntity extends GenericEntity{
  final String id;
  final String? nombrePlanta;
  final String? descripcionPlanta;
  final DateTime? fechaSiembra;
  final DateTime? fechaCocecha;
  final int? nroPlantasSiembra;
  final int? nroPlantasCocecha;
  final Timestamp? timestamp;

  PeriodoCultivoEntity({
    String? id,
    String? nombrePlanta,
    String? descripcionPlanta,
    DateTime? fechaSiembra,
    DateTime? fechaCocecha,
    int? nroPlantasSiembra,
    int? nroPlantasCocecha,
    Timestamp? timestamp,
  }): this.id = id ?? '',
  this.nombrePlanta = nombrePlanta ?? '',
  this.descripcionPlanta = descripcionPlanta ?? '',
  this.fechaSiembra = fechaSiembra ?? DateTime.now(),
  this.fechaCocecha = fechaCocecha ?? DateTime.now(),
  this.nroPlantasSiembra = nroPlantasSiembra ?? 0,
  this.nroPlantasCocecha = nroPlantasCocecha ?? 0,
  this.timestamp = timestamp ?? Timestamp.now();

  static PeriodoCultivoEntity empty = PeriodoCultivoEntity(id: '');
  bool get isEmpty => this != PeriodoCultivoEntity.empty;
  bool get isNotEmpty => this == PeriodoCultivoEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'nombrePlanta': this.nombrePlanta,
      'descripcionPlanta': this.descripcionPlanta,
      'fechaSiembra': this.fechaSiembra,
      'fechaCocecha': this.fechaCocecha,
      'nroPlantasSiembra': this.nroPlantasSiembra,
      'nroPlantasCocecha': this.nroPlantasCocecha,
      'timestamp': this.timestamp
    };
  }

  @override
  List<Object?> get props => [id, nombrePlanta, descripcionPlanta, fechaSiembra, fechaCocecha, nroPlantasSiembra, nroPlantasCocecha, timestamp];

  @override
  String toString(){
    return 'PeriodoCultivoEntity { id: $id, nombrePlanta: $nombrePlanta, descripcionPlanta: $descripcionPlanta, fechaSiembra: $fechaSiembra, fechaCocecha: $fechaCocecha, nroPlantasSiembra: $nroPlantasSiembra, nroPlantasCocecha: $nroPlantasCocecha, timestamp: $timestamp }';
  }

  static PeriodoCultivoEntity fromJson(Map<String, Object> json) {
    return PeriodoCultivoEntity(
      id: json['id'] as String,
      nombrePlanta: json['nombrePlanta'] as String,
      descripcionPlanta: json['descripcionPlanta'] as String,
      fechaSiembra: json['fechaSiembra'] as DateTime,
      fechaCocecha: json['fechaCocecha'] as DateTime,
      nroPlantasSiembra: json['nroPlantasSiembra'] as int,
      nroPlantasCocecha: json['nroPlantasCocecha'] as int,
      timestamp: json['timestamp'] as Timestamp
    );
  }

  static PeriodoCultivoEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;
    if(data == null){
      return  throw Exception();
    } else {
      return PeriodoCultivoEntity(
        id: data['id'] as String,
        nombrePlanta: data['nombrePlanta'] as String,
        descripcionPlanta: data['descripcionPlanta'] as String,
        fechaSiembra: data['fechaSiembra'] as DateTime,
        fechaCocecha: data['fechaCocecha'] as DateTime,
        nroPlantasSiembra: data['nroPlantasSiembra'] as int,
        nroPlantasCocecha: data['nroPlantasCocecha'] as int,
        timestamp: data['timestamp'] as Timestamp
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'nombrePlanta': nombrePlanta,
      'descripcionPlanta': descripcionPlanta,
      'fechaSiembra': fechaSiembra,
      'fechaCocecha': fechaCocecha,
      'nroPlantasSiembra': nroPlantasSiembra,
      'nroPlantasCocecha': nroPlantasCocecha,
      'timestamp': timestamp
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}