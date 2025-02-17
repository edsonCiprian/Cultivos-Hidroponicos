import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/entities/app_request/peticiones_app_entity.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:uuid/uuid.dart';

class PeticionesAppCollection extends GenericCollection{
  final String id;
  final int? codigoTarea;
  final String? descripcionTarea;
  final String? estadoTarea;
  final Timestamp? timestamp;

  PeticionesAppCollection({
    String? id,
    int? codigoTarea,
    String? descripcionTarea,
    String? estadoTarea,
    Timestamp? timestamp,
  }):
    this.id = id ?? Uuid().v4(),
  this.codigoTarea = codigoTarea ?? 0,
  this.descripcionTarea = descripcionTarea ?? '',
  this.estadoTarea = estadoTarea ?? '',
  this.timestamp = timestamp ?? Timestamp.now();

  PeticionesAppCollection copyWith({
    String? id,
    int? codigoTarea,
    String? descripcionTarea,
    String? estadoTarea,
  Timestamp? timestamp,
  }) {
    return PeticionesAppCollection(
      id: id,
      codigoTarea: codigoTarea ?? this.codigoTarea,
      descripcionTarea: descripcionTarea ?? this.descripcionTarea,
      estadoTarea: estadoTarea ?? this.estadoTarea,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  int get hashCode {
    return codigoTarea.hashCode ^
    descripcionTarea.hashCode ^
    estadoTarea.hashCode ^
    timestamp.hashCode;
  }

  @override
  List<Object?> get props => [id, codigoTarea, descripcionTarea, estadoTarea, timestamp];

  @override
  String toString() {
    return 'PeticionesAppCollection{id: $id, codigoTarea: $codigoTarea, descripcionTarea: $descripcionTarea, estadoTarea: $estadoTarea, timestamp: $timestamp}';
  }

  @override
  PeticionesAppEntity toEntity() {
    return PeticionesAppEntity(
      id: id,
      codigoTarea: codigoTarea,
      descripcionTarea: descripcionTarea,
      estadoTarea: estadoTarea,
      timestamp: timestamp,
    );
  }
}