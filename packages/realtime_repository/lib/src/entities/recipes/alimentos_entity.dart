import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

class AlimentosEntity extends GenericEntity{
  final String id;
  final String? alimento;
  final String? categoria;
  final String? fuente;
  final double? porcion_gr;
  final String? subCategoria;
  final double? vitaminaD;

  AlimentosEntity({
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
        this.porcion_gr = porcion_gr ?? 0,
        this.subCategoria = subCategoria ?? "",
        this.vitaminaD = vitaminaD ?? 0;

  static AlimentosEntity empty = AlimentosEntity(id: '');
  bool get isEmpty => this== AlimentosEntity.empty;
  bool get isNotEmpty => this != AlimentosEntity.empty;


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'alimento': alimento,
      'categoria': categoria,
      'fuente': fuente,
      'porcion_gr': porcion_gr,
      'subCategoria': subCategoria,
      'vitaminaD': vitaminaD,
    };
  }
  List<Object?> get props => [id, alimento, categoria, fuente, porcion_gr, subCategoria, vitaminaD];

  @override
  String toString() {
    return 'AlimentosEntity { id: $id, alimento: $alimento, categoria: $categoria, fuente: $fuente, porcion_gr: $porcion_gr, subCategoria: $subCategoria, vitaminaD: $vitaminaD }';
  }
  static AlimentosEntity fromJson(Map<String, dynamic> json) {
    return AlimentosEntity(
      id: json['id'] as String? ?? '',
      alimento: json['alimento'] as String?,
      categoria: json['categoria'] as String?,
      fuente: json['fuente'] as String?,
      porcion_gr: json['porcion_gr'] as double?,
      subCategoria: json['subCategoria'] as String?,
      vitaminaD: json['vitaminaD'] as double?,
    );
  }

  static AlimentosEntity fromSnapshot(DocumentSnapshot snap) {
    final data = snap.data() as Map<String, dynamic>?;
    if (data == null) {
      throw Exception('Data is null');
    }
    // Handle the parsing of double values gracefully
    double? porcion_gr;
    double? vitaminaD;
    String? categoria;
    if (data['porcion_gr'] is double) {
      porcion_gr = data['porcion_gr'];
    } else if (data['porcion_gr'] is int) {
      porcion_gr = (data['porcion_gr'] as int).toDouble();
    }

    if (data['vitaminaD'] is double) {
      vitaminaD = data['vitaminaD'];
    } else if (data['vitaminaD'] is int) {
      vitaminaD = (data['vitaminaD'] as int).toDouble();
    }
    if(data['categoria'] is String){
      categoria =data['categoria'];
    }else{categoria="";}
    return AlimentosEntity(
      id: data['id'],
      alimento: data['alimento'],
      categoria: categoria,
      fuente: data['fuente'],
      porcion_gr: porcion_gr ?? 0.0,
      subCategoria: data['subCategoria'],
      vitaminaD: vitaminaD ?? 0.0,
    );
  }

  Map<String, dynamic> toDocument() {
    return {
      'id': id,
      'alimento': alimento,
      'categoria': categoria,
      'fuente': fuente,
      'porcion': porcion_gr,
      'subCategoria': subCategoria,
      'vitaminaD': vitaminaD,
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}
