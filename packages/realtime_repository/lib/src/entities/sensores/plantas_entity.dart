
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/src/entities/entities.dart';


class PlantasEntity extends SensoresEntity{
  //Atributos
  final double? potencialHidrogeno;
  final double? oxigenoDisuelto;
  final double? conductividadElectrica;
  final bool? estadoPlanta;
  final Timestamp? timestamp;

  PlantasEntity({
    String? id,
    double? temperatura,
    double? potencialHidrogeno,
    double? oxigenoDisuelto,
    double? conductividadElectrica,
    bool? estadoPlanta,
    Timestamp? timestamp
  }): this.potencialHidrogeno = potencialHidrogeno ?? 0,
      this.oxigenoDisuelto = oxigenoDisuelto ?? 0,
      this.conductividadElectrica = conductividadElectrica ?? 0,
      this.estadoPlanta = estadoPlanta ?? true, // true: valores correctos/false:valores a corregir
      this.timestamp = timestamp ?? Timestamp.now(),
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
      'estadoPlanta': this.estadoPlanta,
      'timestamp': this.timestamp
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, temperatura, potencialHidrogeno, oxigenoDisuelto, conductividadElectrica, estadoPlanta, timestamp];

  @override
  String toString() {
    return 'PlantasEntity { id: $id, temperatura: $temperatura, potencialHidrogeno: $potencialHidrogeno,'
        'oxigenoDisuelto: $oxigenoDisuelto, conductividadElectrica: $conductividadElectrica, estadoPlanta: $estadoPlanta, timestamp: $timestamp }';
  }

  static PlantasEntity fromJson(Map<String, Object> json) {
    return PlantasEntity(
      id: json['id'] as String,
      temperatura: json['temperatura'] as double,
      potencialHidrogeno: json['potencialHidrogeno'] as double,
      oxigenoDisuelto: json['oxigenoDisuelto'] as double,
      conductividadElectrica: json['conductividadElectrica'] as double,
      estadoPlanta: json['estadoPlanta'] as bool,
      timestamp: json['timestamp'] as Timestamp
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
          estadoPlanta: (data.containsKey('estadoPlanta') && data['estadoPlanta'] is bool)
              ? data['estadoPlanta'] as bool
              : (data['estadoPlanta']?.toString().toLowerCase() == 'true'),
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
      'oxigenoDisuelto': oxigenoDisuelto,
      'conductividadElectrica': conductividadElectrica,
      'estadoPlanta': estadoPlanta,
      'timestamp': timestamp
    };
  }

  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();


}

