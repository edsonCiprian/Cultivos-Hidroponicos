

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class TanqueEntity extends SensoresEntity{
  //Atributos
  final double? potencialHidrogeno;
  final double? conductividadElectrica;


  TanqueEntity({
    String? id,
    double? temperatura,
    double? potencialHidrogeno,
    double? conductividadElectrica,
  }): this.potencialHidrogeno = potencialHidrogeno ?? 0,
      this.conductividadElectrica = conductividadElectrica ?? 0,
      super(id: id,temperatura: temperatura);

  static TanqueEntity empty = TanqueEntity(id: '');
  bool get isEmpty => this!= TanqueEntity.empty;
  bool get isNotEmpty => this != TanqueEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'temperatura': this.temperatura,
      'potencialHidrogeno': this.potencialHidrogeno,
      'conductividadElectrica': this.conductividadElectrica,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, temperatura, potencialHidrogeno, conductividadElectrica];




  @override
  String toString() {
    return 'TanqueEntity { id: $id, temperatura: $temperatura,potencialHidrogeno: $potencialHidrogeno, '
        ' conductividadElectrica: $conductividadElectrica }';
  }

  static TanqueEntity fromJson(Map<String, Object> json) {
    return TanqueEntity(
      id: json['id'] as String,
      temperatura: json['temperatura'] as double,
      potencialHidrogeno: json['potencialHidrogeno'] as double,
      conductividadElectrica: json['conductividadElectrica'] as double,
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
      );
    }
  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'temperatura': temperatura,
      'potencialHidrogeno': potencialHidrogeno,
      'conductividadElectrica': conductividadElectrica,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}

