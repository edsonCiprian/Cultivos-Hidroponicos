import 'package:realtime_repository/src/entities/sensor_status/estado_actuadores_entity.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:uuid/uuid.dart';

@immutable
class EstadoActuadoresCollection extends GenericCollection {
  final String id;
  final bool? bombaA;
  final bool? bombaB;
  final bool? bombaC;
  final bool? bombaAcidoA;
  final bool? bombaAcidoB;
  final bool? electrobomba;
  final bool? solenoide;
  final Timestamp timestamp;

  EstadoActuadoresCollection({
    String? id,
    bool? bombaA,
    bool? bombaB,
    bool? bombaC,
    bool? bombaAcidoA,
    bool? bombaAcidoB,
    bool? electrobomba,
    bool? solenoide,
    Timestamp? timestamp,
  })  : id = id ?? const Uuid().v4(),
        bombaA = bombaA,
        bombaB = bombaB,
        bombaC = bombaC,
        bombaAcidoA = bombaAcidoA,
        bombaAcidoB = bombaAcidoB,
        electrobomba = electrobomba,
        solenoide = solenoide,
        timestamp = timestamp ?? Timestamp.now();

  EstadoActuadoresCollection copyWith({
    String? id,
    bool? bombaA,
    bool? bombaB,
    bool? bombaC,
    bool? bombaAcidoA,
    bool? bombaAcidoB,
    bool? electrobomba,
    bool? solenoide,
    Timestamp? timestamp,
  }) {
    return EstadoActuadoresCollection(
      id: id ?? this.id,
      bombaA: bombaA ?? this.bombaA,
      bombaB: bombaB ?? this.bombaB,
      bombaC: bombaC ?? this.bombaC,
      bombaAcidoA: bombaAcidoA ?? this.bombaAcidoA,
      bombaAcidoB: bombaAcidoB ?? this.bombaAcidoB,
      electrobomba: electrobomba ?? this.electrobomba,
      solenoide: solenoide ?? this.solenoide,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  int get hashCode {
    return id.hashCode ^
        bombaA.hashCode ^
        bombaB.hashCode ^
        bombaC.hashCode ^
        bombaAcidoA.hashCode ^
        bombaAcidoB.hashCode ^
        electrobomba.hashCode ^
        solenoide.hashCode ^
        timestamp.hashCode;
  }

  @override
  List<Object?> get props => [
        id,
        bombaA,
        bombaB,
        bombaC,
        bombaAcidoA,
        bombaAcidoB,
        electrobomba,
        solenoide,
        timestamp,
      ];

  @override
  String toString() {
    return 'EstadoActuadoresCollection { id: $id, bombaA: $bombaA, bombaB: $bombaB, '
        'bombaC: $bombaC, bombaAcidoA: $bombaAcidoA, bombaAcidoB: $bombaAcidoB, '
        'electrobomba: $electrobomba, solenoide: $solenoide, timeStamp: $timestamp }';
  }

  @override
  EstadoActuadoresEntity toEntity() {
    return EstadoActuadoresEntity(
      id: id,
      bombaA: bombaA,
      bombaB: bombaB,
      bombaC: bombaC,
      bombaAcidoA: bombaAcidoA,
      bombaAcidoB: bombaAcidoB,
      electrobomba: electrobomba,
      solenoide: solenoide,
      timestamp: timestamp,
    );
  }

  static EstadoActuadoresCollection fromEntity(EstadoActuadoresEntity entity) {
    return EstadoActuadoresCollection(
      id: entity.id,
      bombaA: entity.bombaA,
      bombaB: entity.bombaB,
      bombaC: entity.bombaC,
      bombaAcidoA: entity.bombaAcidoA,
      bombaAcidoB: entity.bombaAcidoB,
      electrobomba: entity.electrobomba,
      solenoide: entity.solenoide,
      timestamp: entity.timestamp,
    );
  }
}
