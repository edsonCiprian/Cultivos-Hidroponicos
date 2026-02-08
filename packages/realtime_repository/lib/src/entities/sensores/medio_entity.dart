

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class MedioEntity extends SensoresEntity{
  //Atributos
  final double? humedad;
  final String? luz;
  final double? precipitacion;
  // final String? co2;

  MedioEntity({
    String? id,
    double? temperatura,
    double? humedad,
    String? luz,
    double? precipitacion
  }):   this.humedad = humedad ?? 0,
        this.luz = luz ?? '',
        this.precipitacion = precipitacion ?? 0,
        super(id: id,temperatura: temperatura);

  static MedioEntity empty = MedioEntity(id: '');
  bool get isEmpty => this!= MedioEntity.empty;
  bool get isNotEmpty => this != MedioEntity.empty;


  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'temperatura': this.temperatura,
      'humedad': this.humedad,
      'luz': this.luz,
      'precipitacion': this.precipitacion,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, temperatura, humedad, luz, precipitacion];

  @override
  String toString() {
    return 'MedioEntity { id: $id, temperatura: $temperatura, humedad: $humedad, luz: $luz , precipitacion:$precipitacion}';
  }

  static MedioEntity fromJson(Map<String, Object> json) {
    return MedioEntity(
        id: json['id'] as String,
        temperatura: json['temperatura'] as double,
        humedad: json['humedad'] as double,
        luz: json['luz'] as String?,
        precipitacion: json['precipitacion'] as double,
    );
  }

  static MedioEntity fromSnapshot(DocumentSnapshot snap) {
    final data = snap.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Documento vacío: ${snap.id}');
    }

    return MedioEntity(
      id: data['id']?.toString() ?? snap.id,
      temperatura: (data['temperatura'] ?? 0).toDouble(),
      humedad: (data['humedad'] ?? 0).toDouble(),
      luz: data['luz']?.toString() ?? 'N/A',
      precipitacion: (data['precipitacion'] ?? 0).toDouble(),
    );
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'temperatura': temperatura,
      'humedad': humedad,
      'luz': luz,
      'precipitacion': precipitacion
    };
  }

  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}

