import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

@immutable
class Alimentos extends GenericCollection{
  final String id;
  final String alimento;
  final String categoria;
  final String fuente;
  final double porcion_gr;
  final String subCategoria;
  final double vitaminaD;

  Alimentos({
    String? id,
    String? alimento,
    String? categoria,
    String? fuente,
    double? porcion_gr,
    String? subCategoria,
    double? vitaminaD,
  })  : this.id = id ?? Uuid().v4(),
        this.alimento = alimento ?? "",
        this.categoria = categoria ?? "",
        this.fuente = fuente ?? "",
        this.porcion_gr = porcion_gr ?? 0.0,
        this.subCategoria = subCategoria ?? "",
        this.vitaminaD = vitaminaD ?? 0.0;

  Alimentos copyWith({
    String? id,
    String? alimento,
    String? categoria,
    String? fuente,
    double? porcion_gr,
    String? subCategoria,
    double? vitaminaD,
  }) {
    return Alimentos(
      id: id ?? this.id,
      alimento: alimento ?? this.alimento,
      categoria: categoria ?? this.categoria,
      fuente: fuente ?? this.fuente,
      porcion_gr: porcion_gr ?? this.porcion_gr,
      subCategoria: subCategoria ?? this.subCategoria,
      vitaminaD: vitaminaD ?? this.vitaminaD,
    );
  }

  @override
  int get hashCode {
    return id.hashCode ^
    alimento.hashCode ^
    categoria.hashCode ^
    fuente.hashCode ^
    porcion_gr.hashCode ^
    subCategoria.hashCode ^
    vitaminaD.hashCode;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Alimentos &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            alimento == other.alimento &&
            categoria == other.categoria &&
            fuente == other.fuente &&
            porcion_gr == other.porcion_gr &&
            subCategoria == other.subCategoria &&
            vitaminaD == other.vitaminaD;
  }

  @override
  String toString() {
    return 'Alimentos{ id: $id, alimento: $alimento, categoria: $categoria, fuente: $fuente, porcion_gr: $porcion_gr, subCategoria: $subCategoria, vitaminaD: $vitaminaD }';
  }

  @override
  AlimentosEntity toEntity() {
    return AlimentosEntity(
      id: id,
      alimento: alimento,
      categoria: categoria,
      fuente: fuente,
      porcion_gr: porcion_gr,
      subCategoria: subCategoria,
      vitaminaD: vitaminaD,
    );
  }

  static Alimentos fromEntity(AlimentosEntity entity) {
    return Alimentos(
      id: entity.id,
      alimento: entity.alimento,
      categoria: entity.categoria,
      fuente: entity.fuente,
      porcion_gr: entity.porcion_gr,
      subCategoria: entity.subCategoria,
      vitaminaD: entity.vitaminaD,
    );
  }
}
