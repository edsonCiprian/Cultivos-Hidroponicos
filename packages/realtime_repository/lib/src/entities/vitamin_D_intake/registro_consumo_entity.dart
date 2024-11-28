import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

import '../../../realtime_repository.dart';

class RegistroConsumoEntity extends GenericEntity {
  final String id;
  final String? userID;
  final String? recetaID;
  final double? vitaminaD;
  final String? menu;
  final Timestamp timeStamp;

  RegistroConsumoEntity({
    String ?id,
    String? userID,
    String? recetaID,
    double? vitaminaD,
    String? menu,
    Timestamp? timeStamp,
  }):
      this.id = id ?? Uuid().v4(),
      this.userID = userID ?? "",
      this.recetaID = recetaID ?? "",
      this.vitaminaD = vitaminaD ?? 0,
      this.menu = menu ?? "",
      this.timeStamp = timeStamp ?? Timestamp.now();


  static RegistroConsumoEntity empty = RegistroConsumoEntity(id: '');
  bool get isEmpty => this== RegistroConsumoEntity.empty;
  bool get isNotEmpty => this != RegistroConsumoEntity.empty;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userID': userID,
      'recetaID': recetaID,
      'vitaminaD': vitaminaD,
      'menu': menu,
      'timeStamp': timeStamp,
    };
  }

  @override
  List<Object?> get props => [id, userID, recetaID, vitaminaD, menu, timeStamp];

  @override
  String toString() {
    return 'RegistroConsumoEntity { id: $id, userID: $userID, recetaID: $recetaID, vitaminaD: $vitaminaD, menu: $menu, timeStamp: $timeStamp }';
  }

  static RegistroConsumoEntity fromJson(Map<String, dynamic> json) {
    return RegistroConsumoEntity(
      id: json['id'] as String,
      userID: json['userID'] as String?,
      recetaID: json['recetaID'] as String?,
      vitaminaD: json['vitaminaD'] as double?,
      menu: json['menu'] as String?,
      timeStamp: json['timeStamp'] as Timestamp,
    );
  }

  static RegistroConsumoEntity fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>?;
    if (data == null) {
      throw Exception('Data is null');
    } else {
      double? vitaminaD;
      Timestamp timeStamp;
      if (data['vitaminaD'] is double) {
        vitaminaD = data['vitaminaD'];
      }else if (data['vitaminaD'] is int) {
        vitaminaD = (data['vitaminaD'] as int).toDouble();
      }
      if(data['timeStamp'] is Null){
        timeStamp = Timestamp.now();
      }else{
        timeStamp = data['timeStamp'] as Timestamp;
      }
      return RegistroConsumoEntity(
        id: data['id'] as String,
        userID: data['userID'] as String?,
        recetaID: data['recetaID'] as String?,
        vitaminaD: vitaminaD,
        menu: data['menu'] as String?,
        timeStamp: timeStamp
      );
    }
  }

  Map<String, dynamic> toDocument() {
    return {
      'id': id,
      'userID': userID,
      'recetaID': recetaID,
      'vitaminaD': vitaminaD,
      'menu': menu,
      'timeStamp': timeStamp,
    };
  }
  @override
  bool? get stringify => throw UnimplementedError();
}
