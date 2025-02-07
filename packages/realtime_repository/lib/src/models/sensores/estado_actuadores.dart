import 'package:realtime_repository/src/entities/sensor_status/estado_actuadores_entity.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:uuid/uuid.dart';

@immutable
class EstadoActuadoresCollection extends GenericCollection{
  final String id;
  final bool? bombaSolucionNutritivaA;
  final bool? bombaSolucionNutritivaB;
  final bool? bombaSolucionNutritivaC;
  final bool? bombaRilay;
  final bool? rilayAcido;
  final bool? rilayBombaPrincipal;
  final bool? rilayBombaMezcla;
  final String? mensaje;
  final Timestamp timestamp;

  EstadoActuadoresCollection({
    String? id,
    bool? bombaSolucionNutritivaA,
    bool? bombaSolucionNutritivaB,
    bool? bombaSolucionNutritivaC,
    bool? bombaRilay,
    bool? rilayAcido,
    bool? rilayBombaPrincipal,
    bool? rilayBombaMezcla,
    String? mensaje,
    Timestamp? timestamp,
  }):
    this.id = id ?? Uuid().v4(),
    this.bombaSolucionNutritivaA = bombaSolucionNutritivaA,
    this.bombaSolucionNutritivaB = bombaSolucionNutritivaB,
    this.bombaSolucionNutritivaC = bombaSolucionNutritivaC,
    this.bombaRilay = bombaRilay,
    this.rilayAcido = rilayAcido,
    this.rilayBombaPrincipal = rilayBombaPrincipal,
    this.rilayBombaMezcla = rilayBombaMezcla,
    this.mensaje = mensaje,
    this.timestamp = timestamp ?? Timestamp.now();

  EstadoActuadoresCollection copyWith({
    String? id,
    bool? bombaSolucionNutritivaA,
  bool? bombaSolucionNutritivaB,
  bool? bombaSolucionNutritivaC,
  bool? bombaRilay,
  bool? rilayAcido,
  bool? rilayBombaPrincipal,
  bool? rilayBombaMezcla,
  String? mensaje,
  Timestamp? timestamp,
  }){
    return EstadoActuadoresCollection(
      id: id,
      bombaSolucionNutritivaA: bombaSolucionNutritivaA ?? this.bombaSolucionNutritivaA,
      bombaSolucionNutritivaB: bombaSolucionNutritivaB ?? this.bombaSolucionNutritivaB,
      bombaSolucionNutritivaC: bombaSolucionNutritivaC ?? this.bombaSolucionNutritivaC,
      bombaRilay: bombaRilay ?? this.bombaRilay,
      rilayAcido: rilayAcido ?? this.rilayAcido,
      rilayBombaPrincipal: rilayBombaPrincipal ?? this.rilayBombaPrincipal,
      rilayBombaMezcla: rilayBombaMezcla ?? this.rilayBombaMezcla,
      mensaje: mensaje ?? this.mensaje,
      timestamp: timestamp ?? this.timestamp
    );
  }

  int get hashCode {
    return id.hashCode ^
    bombaSolucionNutritivaA.hashCode ^
    bombaSolucionNutritivaB.hashCode ^
    bombaSolucionNutritivaC.hashCode ^
    bombaRilay.hashCode ^
    rilayAcido.hashCode ^
    rilayBombaPrincipal.hashCode ^
    rilayBombaMezcla.hashCode ^
    mensaje.hashCode ^
    timestamp.hashCode;
  }

  @override
  List<Object?> get props => [id, bombaSolucionNutritivaA, bombaSolucionNutritivaB, bombaSolucionNutritivaC, bombaRilay, rilayAcido, rilayBombaPrincipal, rilayBombaMezcla, mensaje, timestamp];

  @override
  String toString() {
    return 'EstadoActuadoresCollection { id: $id, bombaSolucionNutritivaA: $bombaSolucionNutritivaA, bombaSolucionNutritivaB: $bombaSolucionNutritivaB, bombaSolucionNutritivaC: $bombaSolucionNutritivaC, bombaRilay: $bombaRilay, rilayAcido: $rilayAcido, rilayBombaPrincipal: $rilayBombaPrincipal, rilayBombaMezcla: $rilayBombaMezcla, mensaje: $mensaje, timestamp: $timestamp }';
  }

  @override
  EstadoActuadoresEntity toEntity(){
    return EstadoActuadoresEntity(
      id: id,
      bombaSolucionNutritivaA: bombaSolucionNutritivaA,
      bombaSolucionNutritivaB: bombaSolucionNutritivaB,
      bombaSolucionNutritivaC: bombaSolucionNutritivaC,
      bombaRilay: bombaRilay,
      rilayAcido: rilayAcido,
      rilayBombaPrincipal: rilayBombaPrincipal,
      rilayBombaMezcla: rilayBombaMezcla,
      mensaje: mensaje,
      timestamp: timestamp
    );
  }
}