import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

class PeticionesAppEntity extends GenericEntity{
  final String id;
  final int? codigoTarea;
  final String? descripcionTarea;
  final String? estadoTarea;
  final Timestamp? timestamp;

  PeticionesAppEntity({
    String? id,
    int? codigoTarea,
    String? descripcionTarea,
    String? estadoTarea,
    Timestamp? timestamp,
  }):
      this.id = id ?? Uuid().v4(),
      this.codigoTarea = codigoTarea ?? 0,
      this.descripcionTarea = descripcionTarea ?? '',
      this.estadoTarea = estadoTarea ?? '',
      this.timestamp = timestamp ?? Timestamp.now();

  static PeticionesAppEntity empty = PeticionesAppEntity(id: '');
  bool get isEmpty => this == PeticionesAppEntity.empty;
  bool get isNotEmpty => this != PeticionesAppEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'codigoTarea': this.codigoTarea,
      'descripcionTarea': this.descripcionTarea,
      'estadoTarea': this.estadoTarea,
      'timestamp': this.timestamp,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, codigoTarea, descripcionTarea, estadoTarea, timestamp];

  @override
  String toString() {
    return 'PeticionesAppEntity{id: $id, codigoTarea: $codigoTarea, descripcionTarea: $descripcionTarea, estadoTarea: $estadoTarea, timestamp: $timestamp}';
  }

  static PeticionesAppEntity fromJson(Map<String, Object> json) {
    return PeticionesAppEntity(
      id: json['id'] as String,
      codigoTarea: json['codigoTarea'] as int,
      descripcionTarea: json['descripcionTarea'] as String,
      estadoTarea: json['estadoTarea'] as String,
      timestamp: json['timestamp'] as Timestamp,
    );
  }

  static PeticionesAppEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){
      return  throw Exception();
    } else {
      return PeticionesAppEntity(
      id: data['id'],
      codigoTarea: data['codigoTarea'],
      descripcionTarea: data['descripcionTarea'],
      estadoTarea: data['estadoTarea'],
      timestamp: data['timestamp'],
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'codigoTarea': codigoTarea,
      'descripcionTarea': descripcionTarea,
      'estadoTarea': estadoTarea,
      'timestamp': timestamp,
    };
  }

  Map<String, Object?> toFBDocument() {
    return {
      'id': id,
      'codigoTarea': codigoTarea,
      'descripcionTarea': descripcionTarea,
      'estadoTarea': estadoTarea,
      'timestamp': timestamp,
    };
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'codigoTarea': codigoTarea,
      'descripcionTarea': descripcionTarea,
      'estadoTarea': estadoTarea,
      'timestamp': timestamp,
    };
  }

  @override
  bool? get stringify => throw UnimplementedError();
}