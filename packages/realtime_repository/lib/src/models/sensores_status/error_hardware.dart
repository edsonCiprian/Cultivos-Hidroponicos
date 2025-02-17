import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/sensor_status/error_hardware_entity.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:uuid/uuid.dart';

class ErrorHardware extends GenericCollection{
  final String id;
  final String? dispositivo;
  final Timestamp? timestamp;

  ErrorHardware({
    String? id,
    String? dispositivo,
    Timestamp? timestamp,
  }):
    this.id = id ?? Uuid().v4(),
    this.dispositivo = dispositivo,
    this.timestamp = timestamp ?? Timestamp.now();

  ErrorHardware copyWith({
    String? id,
    String? dispositivo,
    Timestamp? timestamp,
  }){
    return ErrorHardware(
      id: id ?? this.id,
      dispositivo: dispositivo ?? this.dispositivo,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  int get hashCode {
    return dispositivo.hashCode ^
    timestamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || other is ErrorHardware &&
        runtimeType == other.runtimeType &&
        dispositivo == other.dispositivo &&
        timestamp == other.timestamp;
  }

  @override
  String toString() {
    return 'ErrorHardware { id: $id, dispositivo: $dispositivo, timestamp: $timestamp }';
  }

  @override
  ErrorHardwareEntity toEntity() {
    return ErrorHardwareEntity(
      id: id,
      dispositivo: dispositivo,
      timestamp: timestamp
    );
  }

  static ErrorHardware fromEntity(ErrorHardwareEntity entity){
    return ErrorHardware(
      id: entity.id,
      dispositivo: entity.dispositivo,
      timestamp: entity.timestamp
    );
  }
}