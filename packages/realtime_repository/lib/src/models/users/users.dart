import 'package:realtime_repository/realtime_repository.dart';
import 'package:realtime_repository/src/entities/users/users_entity.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/cupertino.dart';

@immutable
class Usuario extends GenericCollection{
  final String id;
  final String nombre;
  final String email;
  final int edad;
  final String telefono;
  final String sobreMi;

  Usuario({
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


  Usuario copyWith({
    String? id,
    String? nombre,
    String? email,
    int? edad,
    String? telefono,
    String? sobreMi,
  }) {
    return Usuario(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      edad: edad ?? this.edad,
      telefono: telefono ?? this.telefono,
      sobreMi: sobreMi ?? this.sobreMi,
    );
  }

  @override
  int get hashCode {
    return id.hashCode ^
    nombre.hashCode ^
    email.hashCode ^
    edad.hashCode ^
    telefono.hashCode ^
    sobreMi.hashCode;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Usuario &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            nombre == other.nombre &&
            email == other.email &&
            edad == other.edad &&
            telefono == other.telefono &&
            sobreMi == other.sobreMi;
  }

  @override
  String toString() {
    return 'Usuario{ id: $id, nombre: $nombre, email: $email, edad: $edad, telefono: $telefono, sobreMi: $sobreMi }';
  }

  UsuarioEntity toEntity() {
    return UsuarioEntity(
      id: id,
      nombre: nombre,
      email: email,
      edad: edad,
      telefono: telefono,
      sobreMi: sobreMi,
    );
  }

  static Usuario fromEntity(UsuarioEntity entity) {
    return Usuario(
      id: entity.id,
      nombre: entity.nombre,
      email: entity.email,
      edad: entity.edad,
      telefono: entity.telefono,
      sobreMi: entity.sobreMi,
    );
  }
}
