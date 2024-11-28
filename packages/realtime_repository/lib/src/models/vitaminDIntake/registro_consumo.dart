import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/cupertino.dart';

import '../../../realtime_repository.dart';

@immutable
class RegistroConsumo extends GenericCollection {
  final String id;
  final String userID;
  final String recetaID;
  final double vitaminaD;
  final String menu;
  final Timestamp timeStamp;

  RegistroConsumo({
    String? id,
    String? userID,
    String? recetaID,
    double? vitaminaD,
    String? menu,
    Timestamp? timeStamp,
  })  : this.id = id ?? Uuid().v4(),
        this.userID = userID ?? "",
        this.recetaID = recetaID ?? "",
        this.vitaminaD = vitaminaD ?? 0,
        this.menu = menu ?? "",
        this.timeStamp = timeStamp ?? Timestamp.now();

  RegistroConsumo copyWith({
    String? id,
    String? userID,
    String? recetaID,
    double? vitaminaD,
    String? menu,
    Timestamp? timeStamp,
  }) {
    return RegistroConsumo(
      id: id ?? this.id,
      userID: userID ?? this.userID,
      recetaID: recetaID ?? this.recetaID,
      vitaminaD: vitaminaD ?? this.vitaminaD,
      menu: menu ?? this.menu,
      timeStamp: timeStamp ?? this.timeStamp,
    );
  }

  @override
  int get hashCode {
    return id.hashCode ^
    userID.hashCode ^
    recetaID.hashCode ^
    vitaminaD.hashCode ^
    menu.hashCode ^
    timeStamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is RegistroConsumo &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            userID == other.userID &&
            recetaID == other.recetaID &&
            vitaminaD == other.vitaminaD &&
            menu == other.menu &&
            timeStamp == other.timeStamp;
  }

  @override
  String toString() {
    return 'RegistroConsumo{ id: $id, userID: $userID, recetaID: $recetaID, vitaminaD: $vitaminaD, menu: $menu, timeStamp: $timeStamp }';
  }

  @override
  RegistroConsumoEntity toEntity() {
    return RegistroConsumoEntity(
      id: id,
      userID: userID,
      recetaID: recetaID,
      vitaminaD: vitaminaD,
      menu: menu,
      timeStamp: timeStamp,
    );
  }

  static RegistroConsumo fromEntity(RegistroConsumoEntity entity) {
    return RegistroConsumo(
      id: entity.id,
      userID: entity.userID,
      recetaID: entity.recetaID,
      vitaminaD: entity.vitaminaD,
      menu: entity.menu,
      timeStamp: entity.timeStamp,
    );
  }
}
