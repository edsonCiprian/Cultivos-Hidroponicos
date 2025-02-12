import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/greenhouse/invernadero_entity.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:uuid/uuid.dart';

class Invernadero extends GenericCollection{
  final String id;
  final String? temperatura;
  final String? humendad;
  final String? dew;
  final String? rgb;
  final String? lux;
  final Timestamp? timestamp;

  Invernadero({
    String? id,
    String? temperatura,
    String? humendad,
    String? dew,
    String? rgb,
    String? lux,
    Timestamp? timestamp,
  }):
      this.id = id ?? Uuid().v4(),
      this.temperatura = temperatura,
      this.humendad = humendad,
      this.dew = dew,
      this.rgb = rgb,
      this.lux = lux,
  this.timestamp = timestamp ?? Timestamp.now();

  Invernadero copyWith({
    String? id,
    String? temperatura,
    String? humendad,
    String? dew,
    String? rgb,
    String? lux,
  Timestamp? timestamp,
  }){
    return Invernadero(
      id: id,
      temperatura: temperatura ?? this.temperatura,
      humendad: humendad ?? this.humendad,
      dew: dew ?? this.dew,
      rgb: rgb ?? this.rgb,
      lux: lux ?? this.lux,
      timestamp: timestamp ?? this.timestamp
    );
  }

  int get hashCode {
    return temperatura.hashCode ^
    humendad.hashCode ^
    dew.hashCode ^
    rgb.hashCode ^
    lux.hashCode ^
    timestamp.hashCode;
  }

  @override
  bool operator ==(Object other){
    return identical(this, other) || other is Invernadero &&
        runtimeType == other.runtimeType &&
        temperatura == other.temperatura &&
        humendad == other.humendad &&
        dew == other.dew &&
        rgb == other.rgb &&
        lux == other.lux &&
        timestamp == other.timestamp;
  }

  @override
  List<Object?> get props => [id, temperatura, humendad, dew, rgb, lux, timestamp];

  @override
  String toString() {
    return 'Invernadero { id: $id, temperatura: $temperatura, humendad: $humendad, dew: $dew, rgb: $rgb, lux: $lux, timestamp: $timestamp }';
  }

  @override
  InvernaderoEntity toEntity() {
    return InvernaderoEntity(
        id: id,
        temperatura: temperatura,
        humendad: humendad,
        dew: dew,
        rgb: rgb,
        lux: lux,
        timestamp: timestamp
    );
  }
}