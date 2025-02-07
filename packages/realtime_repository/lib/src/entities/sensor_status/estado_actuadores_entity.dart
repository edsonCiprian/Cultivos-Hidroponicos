import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class EstadoActuadoresEntity extends GenericEntity {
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

  EstadoActuadoresEntity({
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
  })
      : this.id = id ?? '',
        this.bombaSolucionNutritivaA = bombaSolucionNutritivaA ?? false,
        this.bombaSolucionNutritivaB = bombaSolucionNutritivaB ?? false,
        this.bombaSolucionNutritivaC = bombaSolucionNutritivaC ?? false,
        this.bombaRilay = bombaRilay ?? false,
        this.rilayAcido = rilayAcido ?? false,
        this.rilayBombaPrincipal = rilayBombaPrincipal ?? false,
        this.rilayBombaMezcla = rilayBombaMezcla ?? false,
        this.mensaje = mensaje ?? '',
        this.timestamp = timestamp ?? Timestamp.now();

  static EstadoActuadoresEntity empty = EstadoActuadoresEntity(id: '');

  bool get isEmpty => this != EstadoActuadoresEntity.empty;

  bool get isNotEmpty => this == EstadoActuadoresEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'bombaSolucionNutritivaA': this.bombaSolucionNutritivaA,
      'bombaSolucionNutritivaB': this.bombaSolucionNutritivaB,
      'bombaSolucionNutritivaC': this.bombaSolucionNutritivaC,
      'bombaRilay': this.bombaRilay,
      'rilayAcido': this.rilayAcido,
      'rilayBombaPrincipal': this.rilayBombaPrincipal,
      'rilayBombaMezcla': this.rilayBombaMezcla,
      'mensaje': this.mensaje,
      'timestamp': this.timestamp
    };
  }

  @override
  List<Object?> get props =>
      [
        id,
        bombaSolucionNutritivaA,
        bombaSolucionNutritivaB,
        bombaSolucionNutritivaC,
        bombaRilay,
        rilayAcido,
        rilayBombaPrincipal,
        rilayBombaMezcla,
        mensaje,
        timestamp
      ];

  @override
  String toString() {
    return 'EstadoActuadoresEntity { id: $id, bombaSolucionNutritivaA: $bombaSolucionNutritivaA,  bombaSolucionNutritivaB: $bombaSolucionNutritivaB, bombaSolucionNutritivaC: $bombaSolucionNutritivaC, '
        'bombaRilay: $bombaRilay, rilayAcido: $rilayAcido, rilayBombaPrincipal: $rilayBombaPrincipal, rilayBombaMezcla: $rilayBombaMezcla, mensaje: $mensaje, timestamp: $timestamp }';
  }

  static EstadoActuadoresEntity fromJson(Map<String, Object> json) {
    return EstadoActuadoresEntity(
      id: json['id'] as String,
      bombaSolucionNutritivaA: json['bombaSolucionNutritivaA'] as bool,
      bombaSolucionNutritivaB: json['bombaSolucionNutritivaB'] as bool,
      bombaSolucionNutritivaC: json['bombaSolucionNutritivaC'] as bool,
      bombaRilay: json['bombaRilay'] as bool,
      rilayAcido: json['rilayAcido'] as bool,
      rilayBombaPrincipal: json['rilayBombaPrincipal'] as bool,
      rilayBombaMezcla: json['rilayBombaMezcla'] as bool,
      mensaje: json['mensaje'] as String,
      timestamp: json['timestamp'] as Timestamp
    );
  }

  static EstadoActuadoresEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null) {
      return throw Exception();
    } else {
      return EstadoActuadoresEntity(
        id: data['id'] as String,
        bombaSolucionNutritivaA: data['bombaSolucionNutritivaA'] as bool,
        bombaSolucionNutritivaB: data['bombaSolucionNutritivaB'] as bool,
        bombaSolucionNutritivaC: data['bombaSolucionNutritivaC'] as bool,
        bombaRilay: data['bombaRilay'] as bool,
        rilayAcido: data['rilayAcido'] as bool,
        rilayBombaPrincipal: data['rilayBombaPrincipal'] as bool,
        rilayBombaMezcla: data['rilayBombaMezcla'] as bool,
        mensaje: data['mensaje'] as String,
        timestamp: data['timestamp'] as Timestamp
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'bombaSolucionNutritivaA': bombaSolucionNutritivaA,
      'bombaSolucionNutritivaB': bombaSolucionNutritivaB,
      'bombaSolucionNutritivaC': bombaSolucionNutritivaC,
      'bombaRilay': bombaRilay,
      'rilayAcido': rilayAcido,
      'rilayBombaPrincipal': rilayBombaPrincipal,
      'rilayBombaMezcla': rilayBombaMezcla,
      'mensaje': mensaje,
      'timestamp': timestamp
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}