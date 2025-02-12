import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/entities.dart';

class ErrorHardwareEntity extends GerminadorEntity{
  final String id;
  final String? dispositivo;
  final Timestamp? timestamp;

  ErrorHardwareEntity({
    String? id,
    String? dispositivo,
    Timestamp? timestamp,
  }):
      this.id = id ?? '',
      this.dispositivo = dispositivo ?? '',
      this.timestamp = timestamp ?? Timestamp.now();

  static ErrorHardwareEntity empty = ErrorHardwareEntity(id: '');
  bool get isEmpty => this != ErrorHardwareEntity.empty;
  bool get isNotEmpty => this != ErrorHardwareEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'dispositivo': this.dispositivo,
      'timestamp': this.timestamp
    };
  }

  @override
  List<Object?> get props => [id, dispositivo, timestamp];

  @override
  String toString(){
    return 'ErrorHardwareEntity { id: $id, dispositivo: $dispositivo, timestamp: $timestamp }';
  }

  static ErrorHardwareEntity fromJson(Map<String, Object> json) {
    return ErrorHardwareEntity(
      id: json['id'] as String,
      dispositivo: json['dispositivo'] as String,
      timestamp: json['timestamp'] as Timestamp
    );
  }

  static ErrorHardwareEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;
    if(data == null) {
      return throw Exception();
    } else {
      return ErrorHardwareEntity(
        id: data['id'] as String,
        dispositivo: data['dispositivo'] as String,
          timestamp: data['timestamp'] as Timestamp
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'dispositivo': dispositivo,
      'timestamp': timestamp
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}