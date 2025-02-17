import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/greenhouse/periodo_cultivo_entity.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:uuid/uuid.dart';

class PeriodoCultivo extends GenericCollection{
  final String id;
  final String? nombrePlanta;
  final String? descripcionPlanta;
  final DateTime? fechaSiembra;
  final DateTime? fechaCocecha;
  final int? nroPlantasSiembra;
  final int? nroPlantasCocecha;
  final Timestamp? timestamp;

  PeriodoCultivo({
    String? id,
    String? nombrePlanta,
    String? descripcionPlanta,
    DateTime? fechaSiembra,
    DateTime? fechaCocecha,
    int? nroPlantasSiembra,
    int? nroPlantasCocecha,
    Timestamp? timestamp,
  }):
    this.id = id ?? Uuid().v4(),
    this.nombrePlanta = nombrePlanta,
    this.descripcionPlanta = descripcionPlanta,
    this.fechaSiembra = fechaSiembra,
    this.fechaCocecha = fechaCocecha,
    this.nroPlantasSiembra = nroPlantasSiembra,
    this.nroPlantasCocecha = nroPlantasCocecha,
    this.timestamp = timestamp ?? Timestamp.now();

  PeriodoCultivo copyWith({
    String? id,
    String? nombrePlanta,
    String? descripcionPlanta,
    DateTime? fechaSiembra,
    DateTime? fechaCocecha,
    int? nroPlantasSiembra,
    int? nroPlantasCocecha,
    Timestamp? timestamp,
  }){
    return PeriodoCultivo(
      id: id,
      nombrePlanta: nombrePlanta ?? this.nombrePlanta,
      descripcionPlanta: descripcionPlanta ?? this.descripcionPlanta,
      fechaSiembra: fechaSiembra ?? this.fechaSiembra,
      fechaCocecha: fechaCocecha ?? this.fechaCocecha,
      nroPlantasSiembra: nroPlantasSiembra ?? this.nroPlantasSiembra,
      nroPlantasCocecha: nroPlantasCocecha ?? this.nroPlantasCocecha,
      timestamp: timestamp ?? this.timestamp
    );
  }

  int get hashCode {
    return nombrePlanta.hashCode ^
    descripcionPlanta.hashCode ^
    fechaSiembra.hashCode ^
    fechaCocecha.hashCode ^
    nroPlantasSiembra.hashCode ^
    nroPlantasCocecha.hashCode ^
    timestamp.hashCode;
  }

  @override
  List<Object?> get props => [id, nombrePlanta, descripcionPlanta, fechaSiembra, fechaCocecha, nroPlantasSiembra, nroPlantasCocecha, timestamp];

  @override
  String toString() {
    return 'PeriodoCultivo { id: $id, nombrePlanta: $nombrePlanta, descripcionPlanta: $descripcionPlanta, fechaSiembra: $fechaSiembra, fechaCocecha: $fechaCocecha, nroPlantasSiembra: $nroPlantasSiembra, nroPlantasCocecha: $nroPlantasCocecha, timestamp: $timestamp }';
  }

  @override
  PeriodoCultivoEntity toEntity(){
    return PeriodoCultivoEntity(
      id: id,
      nombrePlanta: nombrePlanta,
      descripcionPlanta: descripcionPlanta,
      fechaSiembra: fechaSiembra,
      fechaCocecha: fechaCocecha,
      nroPlantasSiembra: nroPlantasSiembra,
      nroPlantasCocecha: nroPlantasCocecha,
      timestamp: timestamp
    );
  }
}