import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

class UsuarioEntity extends GenericEntity{
  final String id;
  final String? nombre;
  final String? email;
  final int? edad;
  final String? telefono;
  final String? sobreMi;

  UsuarioEntity({
    String? id,
    String? nombre,
    String? email,
    int? edad,
    String? telefono,
    String? sobreMi,
  }):
        this.id = id ?? Uuid().v4(),
        this.nombre = nombre ?? "",
        this.email = email ?? "",
        this.edad = edad ?? 18,
        this.telefono = telefono ?? "",
        this.sobreMi = sobreMi ?? "";

  static UsuarioEntity empty = UsuarioEntity(id: '', edad: 18);
  bool get isEmpty => this== UsuarioEntity.empty;
  bool get isNotEmpty => this != UsuarioEntity.empty;


  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'nombre': this.nombre,
      'email': this.email,
      'edad': this.edad,
      'telefono': this.telefono,
      'sobreMi': this.sobreMi,
    };
  }
  @override
  // TODO: implement props
  List<Object?> get props => [id, nombre, email, edad, telefono, sobreMi];

  @override
  String toString() {
    return 'UsuarioEntity { id: $id, nombre: $nombre, email: $email, edad: $edad, telefono: $telefono, sobreMi: $sobreMi }';
  }


  static UsuarioEntity fromJson(Map<String, Object?> json) {
    return UsuarioEntity(
      id: json['id'] as String? ?? '',
      nombre: json['nombre'] as String? ?? '',
      email: json['email'] as String? ?? '',
      edad: json['edad'] as int? ?? 18,
      telefono: json['telefono'] as String? ?? '',
      sobreMi: json['sobreMi'] as String? ?? '',
    );
  }

  static UsuarioEntity fromSnapshot(DocumentSnapshot snap) {
    final data = snap.data() as Map<String, dynamic>?;
    if (data == null) {
      //throw Exception();
      //throw Exception('Data is null');
      return UsuarioEntity(id: "");
    } else {
      return UsuarioEntity(
        id: data['id'] as String? ?? '',
        nombre: data['nombre'] as String? ?? '',
        email: data['email'] as String? ?? '',
        edad: data['edad'] as int? ?? 18,
        telefono: data['telefono'] as String? ?? '',
        sobreMi: data['sobreMi'] as String? ?? '',
      );
    }
  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'edad': edad,
      'telefono': telefono,
      'sobreMi': sobreMi,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}




