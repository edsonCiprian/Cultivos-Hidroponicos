import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:realtime_repository/src/entities/users/users_entity.dart';
import 'package:realtime_repository/src/models/recipes/ingredients.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/cupertino.dart';

import '../../entities/recipes/recipe_entity.dart';

@immutable
class Receta extends GenericCollection{
  final String id;
  final String userID;
  final String nombre;
  final String descripcion;
  final List<Ingredients> ingredientes;
  final String instrucciones;
  final bool meGusta;
  final double porciones;
  final double vitaminaD;
  final Timestamp timeStamp;
  final String categoria;

  Receta({
    String? id,
    String? userID,
    String? nombre,
    String? descripcion,
    List<Ingredients>? ingredientes,
    String? instrucciones,
    bool? meGusta,
    double? porciones,
    double? vitaminaD,
    Timestamp? timeStamp,
    String ? categoria,
  }):
      this.id = id ?? Uuid().v4(),
      this.userID = userID ?? "",
      this.nombre = nombre ?? "",
      this.descripcion = descripcion ?? "",
      this.ingredientes = ingredientes ?? List<Ingredients>.empty(),
      this.instrucciones = instrucciones ?? "",
      this.meGusta = meGusta ?? false,
      this.porciones = porciones ?? 4,
      this.vitaminaD = vitaminaD ?? 0,
      this.timeStamp = timeStamp ?? Timestamp.now(),
      this.categoria = categoria ?? "";


  Receta copyWith({
    String? id,
    String? userID,
    String? nombre,
    String? descripcion,
    List<Ingredients>? ingredientes,
    String? instrucciones,
    bool? meGusta,
    double? porciones,
    double? vitaminaD,
    Timestamp? timeStamp,
    String? categoria
  }) {
    // print("Impresi'on desde el CopyWith");
    // print(userID);
    return Receta(
      id: id ?? this.id,
      userID: userID ?? this.userID,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      ingredientes: ingredientes ?? this.ingredientes,
      instrucciones: instrucciones ?? this.instrucciones,
      meGusta: meGusta ?? this.meGusta,
      porciones:porciones ?? this.porciones,
      vitaminaD:vitaminaD ?? this.vitaminaD,
      timeStamp:timeStamp ?? this.timeStamp,
      categoria: categoria ?? this.categoria
    );
  }
  @override
  int get hashCode {
    return id.hashCode ^
    userID.hashCode ^
    nombre.hashCode ^
    descripcion.hashCode ^
    ingredientes.hashCode ^
    instrucciones.hashCode ^
    meGusta.hashCode^
    porciones.hashCode^
    vitaminaD.hashCode^
    timeStamp.hashCode^
    categoria.hashCode;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Receta &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            userID == other.userID &&
            nombre == other.nombre &&
            descripcion == other.descripcion &&
            ingredientes == other.ingredientes &&
            instrucciones == other.instrucciones &&
            meGusta == other.meGusta &&
            porciones == other.porciones &&
            vitaminaD == other.vitaminaD &&
            timeStamp == other.timeStamp &&
            categoria == other.categoria;

  }
  @override
  String toString() {
    return 'Receta{ id: $id, userID: $userID, nombre: $nombre, descripcion: $descripcion, ingredientes: $ingredientes, instrucciones: $instrucciones, meGusta: $meGusta, porciones: $porciones, vitaminaD: $vitaminaD, timeStamp: $timeStamp, categoria: $categoria }';
  }

  @override
  RecetaEntity toEntity() {
    return RecetaEntity(
      id: id,
      userID: userID,
      nombre: nombre,
      descripcion: descripcion,
      ingredientes: ingredientes,
      instrucciones: instrucciones,
      meGusta: meGusta,
      porciones:porciones,
      vitaminaD:vitaminaD,
      timeStamp: timeStamp,
      categoria: categoria,
    );
  }
  static Receta fromEntity(RecetaEntity entity) {
    return Receta(
      id: entity.id,
      userID: entity.userID,
      nombre: entity.nombre,
      descripcion: entity.descripcion,
      ingredientes: entity.ingredientes,
      instrucciones: entity.instrucciones,
      meGusta: entity.meGusta,
      porciones: entity.porciones,
      vitaminaD: entity.vitaminaD,
      timeStamp: entity.timeStamp,
      categoria: entity.categoria
    );
  }


}

