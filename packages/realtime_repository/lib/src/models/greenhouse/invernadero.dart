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
  final Timestamp? timestamp;

  Invernadero({
    String? id,
    String? temperatura,
    String? humendad,
    String? dew,
    String? rgb,
    Timestamp? timestamp,
  }):
      this.id = id ?? Uuid().v4(),
      this.temperatura = temperatura,
      this.humendad = humendad,
      this.dew = dew,
      this.rgb = rgb,
  this.timestamp = timestamp ?? Timestamp.now();

  Invernadero copyWith({
    String? id,
    String? temperatura,
    String? humendad,
    String? dew,
    String? rgb,
  Timestamp? timestamp,
  }){
    return Invernadero(
      id: id,
      temperatura: temperatura ?? this.temperatura,
      humendad: humendad ?? this.humendad,
      dew: dew ?? this.dew,
      rgb: rgb ?? this.rgb,
      timestamp: timestamp ?? this.timestamp
    );
  }

  int get hashCode {
    return temperatura.hashCode ^
    humendad.hashCode ^
    dew.hashCode ^
    rgb.hashCode ^
    timestamp.hashCode;
  }

  @override
  List<Object?> get props => [id, temperatura, humendad, dew, rgb, timestamp];

  @override
  String toString() {
    return 'Invernadero { id: $id, temperatura: $temperatura, humendad: $humendad, dew: $dew, rgb: $rgb, timestamp: $timestamp }';
  }

  @override
  InvernaderoEntity toEntity() {
    return InvernaderoEntity(
        id: id,
        temperatura: temperatura,
        humendad: humendad,
        dew: dew,
        rgb: rgb,
        timestamp: timestamp
    );
  }
}