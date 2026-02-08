

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class TanqueEntity extends SensoresEntity{
  //Atributos
  final double? potencialHidrogeno;
  final double? conductividadElectrica;
  final double? nivelAgua;
  final bool? estadoTanque; //si los valores del tanque estan bien o no
  final Timestamp? timestamp;

  TanqueEntity({
    String? id,
    double? temperatura,
    double? potencialHidrogeno,
    double? conductividadElectrica,
    double? nivelAgua,
    bool? estadoTanque,
    Timestamp? timestamp,

  }):
    this.potencialHidrogeno = potencialHidrogeno ?? 0,
    this.conductividadElectrica = conductividadElectrica ?? 0,
    this.nivelAgua = nivelAgua ?? 0,
    this.estadoTanque = estadoTanque ?? false,
    this.timestamp = timestamp ?? Timestamp.now(),
    super(id: id,temperatura: temperatura);

  static TanqueEntity empty = TanqueEntity(id: '');
  bool get isEmpty => this == TanqueEntity.empty;
  bool get isNotEmpty => this != TanqueEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'temperatura': this.temperatura,
      'potencialHidrogeno': this.potencialHidrogeno,
      'conductividadElectrica': this.conductividadElectrica,
      'nivelAgua': this.nivelAgua,
      'estadoTanque': this.estadoTanque,
      'timestamp': this.timestamp,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, temperatura, potencialHidrogeno, conductividadElectrica, nivelAgua, estadoTanque, timestamp];

  @override
  String toString() {
    return 'TanqueEntity { id: $id, temperatura: $temperatura,potencialHidrogeno: $potencialHidrogeno, '
        ' conductividadElectrica: $conductividadElectrica, nivelAgua: $nivelAgua, estadoTanque: $estadoTanque, timestamp: $timestamp }';
  }

  static TanqueEntity fromJson(Map<String, Object> json) {
    return TanqueEntity(
      id: json['id'] as String,
      temperatura: json['temperatura'] as double,
      potencialHidrogeno: json['potencialHidrogeno'] as double,
      conductividadElectrica: json['conductividadElectrica'] as double,
      nivelAgua: json['nivelAgua'] as double,
      estadoTanque: json['estadoTanque'] as bool,
      timestamp: json['timestamp'] as Timestamp,
    );
  }

  static TanqueEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;
    if(data == null){
      return throw Exception();
    }
    else{
      return TanqueEntity(
        id: data['id'] as String,
        temperatura: double.parse(data['temperatura'].toString()),
        potencialHidrogeno: double.parse(data['potencialHidrogeno'].toString()),
        conductividadElectrica: double.parse(data['conductividadElectrica'].toString()),
        nivelAgua: double.tryParse(data['nivelAgua']?.toString() ?? '0.0') ?? 0.0, // Evita errores si el dato es `null`
        estadoTanque: (data.containsKey('estadoTanque') && data['estadoTanque'] is bool)
            ? data['estadoTanque'] as bool
            : (data['estadoTanque']?.toString().toLowerCase() == 'true'), // Convierte a bool si es necesario
        timestamp: data['timestamp'] is Timestamp
            ? data['timestamp'] as Timestamp
            : Timestamp.now(), // Si `timestamp` es `null`, usa `Timestamp.now()`
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'temperatura': temperatura,
      'potencialHidrogeno': potencialHidrogeno,
      'conductividadElectrica': conductividadElectrica,
      'nivelAgua': nivelAgua,
      'estadoTanque': estadoTanque,
      'timestamp': timestamp,
    };
  }

  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}

