import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/models/recipes/ingredients.dart';
import 'package:uuid/uuid.dart';

import '../../../realtime_repository.dart';

class RecetaEntity extends GenericEntity {
  final String id;
  final String? userID;
  final String? nombre;
  final String? descripcion;
  final List<Ingredients>? ingredientes;
  final String? instrucciones;
  final bool? meGusta;
  final double? porciones;
  final double? vitaminaD;
  final Timestamp timeStamp;
  final String? categoria;

  RecetaEntity({
    String? id,
    String? userID,
    String? nombre,
    String? descripcion,
    List<Ingredients>? ingredientes,
    String? instrucciones,
    bool? meGusta,
    double ?porciones,
    double? vitaminaD,
    Timestamp? timeStamp,
    String? categoria,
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

  static RecetaEntity empty = RecetaEntity(id: '');
  bool get isEmpty => this== RecetaEntity.empty;
  bool get isNotEmpty => this != RecetaEntity.empty;


  Map<String, Object?> toJson() {
    return {
      'id': id,
      'userID': userID,
      'nombre': nombre,
      'descripcion': descripcion,
      'ingredientes': ingredientes?.map((ingrediente) => ingrediente.toJson()).toList(),
      'instrucciones': instrucciones,
      'meGusta': meGusta,
      'porciones': porciones,
      'vitaminaD': vitaminaD,
      'timeStamp':timeStamp,
      'categoria':categoria,
    };
  }

  @override
  List<Object?> get props => [id, userID, nombre, descripcion, ingredientes, instrucciones, meGusta, porciones, vitaminaD, timeStamp,categoria];

  @override
  String toString() {
    return 'RecetaEntity { id: $id, userID: $userID, nombre: $nombre, descripcion: $descripcion, ingredientes: $ingredientes, instrucciones: $instrucciones, meGusta: $meGusta , porciones: $porciones, vitaminaD: $vitaminaD, timeStamp: $timeStamp, categoria: $categoria}';
  }

  static RecetaEntity fromJson(Map<String, Object?> json) {
    final List<dynamic>? ingredientesJson = json['ingredientes'] as List;
    final List<Ingredients> ingredientes = ingredientesJson != null
        ? ingredientesJson.map((ingredienteJson) => Ingredients.fromJson(ingredienteJson)).toList()
        : [];
    return RecetaEntity(
      id: json['id'] as String? ?? '',
      userID: json['userID'] as String? ?? '',
      nombre: json['nombre'] as String? ?? '',
      descripcion: json['descripcion'] as String? ?? '',
      ingredientes: ingredientes,
      instrucciones: json['instrucciones'] as String? ?? '',
      meGusta: json['meGusta'] as bool? ?? false,
      porciones: json['porciones']  as double,
      vitaminaD: json['vitaminaD'] as double,
      timeStamp: json['timeStamp'] as Timestamp,
      categoria: json['categoria'] as String ?? '',
    );
  }

  static RecetaEntity fromSnapshot(DocumentSnapshot snap) {
    final data = snap.data() as Map<String, dynamic>?;
    if (data == null) {
      throw Exception('Data is null');
    } else {
      final List<dynamic>? ingredientesData = data['ingredientes'];

      List<Ingredients> ingredientes = [];

      if (ingredientesData != null) {
        ingredientes = ingredientesData.map((ingredient) {
          return Ingredients(
            nombre: ingredient['nombre'],
            cantidad: (ingredient['cantidad'] is double)
                ? ingredient['cantidad']
                : double.tryParse(ingredient['cantidad'].toString()) ?? 0.0,
            unidad: ingredient['unidad'],
            vitaminaD: (ingredient['vitaminaD'] is double)
                ? ingredient['vitaminaD']
                : double.tryParse(ingredient['vitaminaD'].toString()) ?? 0.0,
          );
        }).toList();
      }

      // Handle the parsing of double values gracefully
      double? porciones;
      double? vitaminaD;
      Timestamp timeStamp;

      if (data['porciones'] is double) {
        porciones = data['porciones'];
      } else if (data['porciones'] is int) {
        porciones = (data['porciones'] as int).toDouble();
      }

      if (data['vitaminaD'] is double) {
        vitaminaD = data['vitaminaD'];
      } else if (data['vitaminaD'] is int) {
        vitaminaD = (data['vitaminaD'] as int).toDouble();
      }
      if(data['timeStamp'] is Null){
        timeStamp = Timestamp.now();
      }else{
        timeStamp = data['timeStamp'] as Timestamp;
      }

      return RecetaEntity(
        id: data['id'],
        userID: data['userID'],
        nombre: data['nombre'],
        descripcion: data['descripcion'],
        ingredientes: ingredientes,
        instrucciones: data['instrucciones'],
        meGusta: data['meGusta'],
        porciones: porciones ?? 0.0, // Default to 0.0 if parsing fails
        vitaminaD: vitaminaD ?? 0.0, // Default to 0.0 if parsing fails
        timeStamp: timeStamp,
        categoria: data['categoria'],
      );
    }
  }


  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'userID': userID,
      'nombre': nombre,
      'descripcion': descripcion,
      'ingredientes': ingredientes,
      'instrucciones': instrucciones,
      'meGusta': meGusta,
      'porciones':porciones,
      'vitaminaD':vitaminaD,
      'timeStamp':timeStamp,
      'categoria':categoria,
    };
  }
  Map<String, Object?> toFBDocument() {
    return {
      'id': id,
      'userID': userID,
      'nombre': nombre,
      'descripcion': descripcion,
      'ingredientes':  ingredientes?.map((ingredient) => ingredient.toDocument()).toList(),
      'instrucciones': instrucciones,
      'meGusta': meGusta,
      'porciones':porciones,
      'vitaminaD':vitaminaD,
      'timeStamp':timeStamp,
      'categoria':categoria,
    };
  }
  @override
  bool? get stringify => throw UnimplementedError();
}

