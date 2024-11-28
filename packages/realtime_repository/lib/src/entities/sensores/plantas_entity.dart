
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/src/entities/entities.dart';


class PlantasEntity extends SensoresEntity{
  //Atributos
  final double? potencialHidrogeno;
  final double? oxigenoDisuelto;
  final double? conductividadElectrica;

  PlantasEntity({
    String? id,
    double? temperatura,
    double? potencialHidrogeno,
    double?oxigenoDisuelto,
    double?conductividadElectrica,
  }): this.potencialHidrogeno = potencialHidrogeno ?? 0,
      this.oxigenoDisuelto = oxigenoDisuelto ?? 0,
      this.conductividadElectrica = conductividadElectrica ?? 0,
      super(id: id, temperatura: temperatura);

  static PlantasEntity empty = PlantasEntity(id: '');
  bool get isEmpty => this!= PlantasEntity.empty;
  bool get isNotEmpty => this != PlantasEntity.empty;


  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'temperatura': this.temperatura,
      'potencialHidrogeno': this.potencialHidrogeno,
      'oxigenoDisuelto': this.oxigenoDisuelto,
      'conductividadElectrica': this.conductividadElectrica,

    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, temperatura, potencialHidrogeno, oxigenoDisuelto, conductividadElectrica];

  @override
  String toString() {
    return 'PlantasEntity { id: $id, temperatura: $temperatura, potencialHidrogeno: $potencialHidrogeno,'
        'oxigenoDisuelto: $oxigenoDisuelto, conductividadElectrica: $conductividadElectrica}';
  }

  static PlantasEntity fromJson(Map<String, Object> json) {
    return PlantasEntity(
      id: json['id'] as String,
      temperatura: json['temperatura'] as double,
      potencialHidrogeno: json['potencialHidrogeno'] as double,
      oxigenoDisuelto: json['oxigenoDisuelto'] as double,
      conductividadElectrica: json['conductividadElectrica'] as double,

    );
  }

  static PlantasEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){
      return  throw Exception();
    }
    else{
      return PlantasEntity(
        id: data['id'] as String,
        temperatura: double.parse(data['temperatura'].toString()),
        potencialHidrogeno:  double.parse(data['potencialHidrogeno'].toString()),
        oxigenoDisuelto:  double.parse(data['oxigenoDisuelto'].toString()),
        conductividadElectrica: double.parse(data['conductividadElectrica'].toString()),
      );
    }

  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'temperatura': temperatura,
      'potencialHidrogeno': potencialHidrogeno,
      'oxigenoDisuelto': oxigenoDisuelto,
      'conductividadElectrica': conductividadElectrica,
    };
  }

  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();


}

