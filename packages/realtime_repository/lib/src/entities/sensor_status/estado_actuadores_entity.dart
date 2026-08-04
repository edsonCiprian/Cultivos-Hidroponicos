import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class EstadoActuadoresEntity extends GenericEntity {
  final String id;
  final bool? bombaA;
  final bool? bombaB;
  final bool? bombaC;
  final bool? bombaAcidoA;
  final bool? bombaAcidoB;
  final bool? electrobomba;
  final bool? solenoide;
  final Timestamp timestamp;

  EstadoActuadoresEntity({
    String? id,
    bool? bombaA,
    bool? bombaB,
    bool? bombaC,
    bool? bombaAcidoA,
    bool? bombaAcidoB,
    bool? electrobomba,
    bool? solenoide,
    Timestamp? timestamp,
  })  : id = id ?? '',
        bombaA = bombaA ?? false,
        bombaB = bombaB ?? false,
        bombaC = bombaC ?? false,
        bombaAcidoA = bombaAcidoA ?? false,
        bombaAcidoB = bombaAcidoB ?? false,
        electrobomba = electrobomba ?? false,
        solenoide = solenoide ?? false,
        timestamp = timestamp ?? Timestamp.now();

  static EstadoActuadoresEntity empty = EstadoActuadoresEntity(id: '');
  bool get isEmpty => this == EstadoActuadoresEntity.empty;
  bool get isNotEmpty => this != EstadoActuadoresEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'bombaA': bombaA,
      'bombaB': bombaB,
      'bombaC': bombaC,
      'bombaAcidoA': bombaAcidoA,
      'bombaAcidoB': bombaAcidoB,
      'electrobomba': electrobomba,
      'solenoide': solenoide,
      'timeStamp': timestamp,
    };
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
    return 'EstadoActuadoresEntity { id: $id, bombaA: $bombaA, bombaB: $bombaB, '
        'bombaC: $bombaC, bombaAcidoA: $bombaAcidoA, bombaAcidoB: $bombaAcidoB, '
        'electrobomba: $electrobomba, solenoide: $solenoide, timeStamp: $timestamp }';
  }

  static EstadoActuadoresEntity fromJson(Map<String, Object> json) {
    return EstadoActuadoresEntity(
      id: json['id'] as String? ?? '',
      bombaA: json['bombaA'] as bool? ?? false,
      bombaB: json['bombaB'] as bool? ?? false,
      bombaC: json['bombaC'] as bool? ?? false,
      bombaAcidoA: json['bombaAcidoA'] as bool? ?? false,
      bombaAcidoB: json['bombaAcidoB'] as bool? ?? false,
      electrobomba: json['electrobomba'] as bool? ?? false,
      solenoide: json['solenoide'] as bool? ?? false,
      timestamp: (json['timeStamp'] ?? json['timestamp']) as Timestamp?,
    );
  }

  static EstadoActuadoresEntity fromSnapshot(DocumentSnapshot snap) {
    final data = snap.data() as Map<String, dynamic>?;
    if (data == null) {
      throw Exception('Documento vacío: ${snap.id}');
    }

    bool asBool(dynamic value) {
      if (value is bool) return value;
      return value?.toString().toLowerCase() == 'true';
    }

    final rawTs = data['timeStamp'] ?? data['timestamp'];

    return EstadoActuadoresEntity(
      id: data['id']?.toString() ?? snap.id,
      bombaA: asBool(data['bombaA']),
      bombaB: asBool(data['bombaB']),
      bombaC: asBool(data['bombaC']),
      bombaAcidoA: asBool(data['bombaAcidoA']),
      bombaAcidoB: asBool(data['bombaAcidoB']),
      electrobomba: asBool(data['electrobomba']),
      solenoide: asBool(data['solenoide']),
      timestamp: rawTs is Timestamp ? rawTs : Timestamp.now(),
    );
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'bombaA': bombaA,
      'bombaB': bombaB,
      'bombaC': bombaC,
      'bombaAcidoA': bombaAcidoA,
      'bombaAcidoB': bombaAcidoB,
      'electrobomba': electrobomba,
      'solenoide': solenoide,
      'timeStamp': timestamp,
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}
