

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

import '../../../realtime_repository.dart';


class TanqueStatusEntity extends SensoresStatusEntity{
  //Atributos
  final bool? conductividadElectrica;
  final bool? potencialHidrogeno;



  TanqueStatusEntity({
    String? id,
    bool? conductividadElectrica,
    bool? potencialHidrogeno,
    bool? temperatura,

  }):   this.conductividadElectrica = conductividadElectrica ?? false,
        this.potencialHidrogeno = potencialHidrogeno ?? false,
        super(id: id,temperatura: temperatura);

  static TanqueStatusEntity empty = TanqueStatusEntity(id: '');
  bool get isEmpty => this!= TanqueStatusEntity.empty;
  bool get isNotEmpty => this != TanqueStatusEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'conductividadElectrica': this.conductividadElectrica,
      'potencialHidrogeno': this.potencialHidrogeno,
      'temperatura': this.temperatura,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, conductividadElectrica, potencialHidrogeno, temperatura ];




  @override
  String toString() {
    return 'TanqueStatusEntity { id: $id,  conductividadElectrica: $conductividadElectrica, potencialHidrogeno: $potencialHidrogeno, temperatura: $temperatura }';
  }

  static TanqueStatusEntity fromJson(Map<String, Object> json) {
    return TanqueStatusEntity(
      id: json['id'] as String,
      conductividadElectrica: json['conductividadElectrica'] as bool,
      potencialHidrogeno: json['potencialHidrogeno'] as bool,
      temperatura: json['temperatura'] as bool,
    );
  }

  static TanqueStatusEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;
    if(data == null){
      return throw Exception();
    }
    else{
      return TanqueStatusEntity(
        id: data['id'],
        conductividadElectrica: data['conductividadElectrica']  as bool,
        potencialHidrogeno: data['potencialHidrogeno']  as bool,
        temperatura: data['temperatura']  as bool,
      );
    }
  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'conductividadElectrica': conductividadElectrica,
      'potencialHidrogeno': potencialHidrogeno,
      'temperatura': temperatura,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}

