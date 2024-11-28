import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';
import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/models/models.dart';

@immutable
class Germinador extends Sensores{
  //Atributos
  final double dew;
  final double humedad;
  final String luminosidad;
  final String rgb;
  final double tempMedio;
  final Timestamp timeStamp;

  Germinador({
      String? id,
      double? temperatura,
      double? dew,
      double? humedad,
      String? luminosidad,
      String? rgb,
      double? tempMedio,
      Timestamp? timeStamp,
  }): this.dew = dew ?? 0,
      this.humedad = humedad ?? 0,
      this.luminosidad = luminosidad ?? '',
      this.rgb = rgb ?? '',
      this.tempMedio = tempMedio ?? 0,
      this.timeStamp = timeStamp ?? Timestamp.now(),
      super(id:id,temperatura: temperatura);
      // final String? co2;

  Germinador copyWith({
    double? temperatura, double? dew, double? humedad,
    String? luminosidad, String? rgb, double ? tempMedio, Timestamp? timeStamp,
  }){
    return Germinador(
      id: id,
      temperatura: temperatura ?? this.temperatura,
      dew: dew ?? this.dew,
      humedad: humedad ?? this.humedad,
      luminosidad: luminosidad ?? this.luminosidad,
      rgb: rgb ?? this.rgb,
      tempMedio: tempMedio ?? this.tempMedio,
      timeStamp: timeStamp ?? this.timeStamp,
    );
  }


  @override
  // TODO: implement hashCode
  int get hashCode {
    return temperatura.hashCode ^
            dew.hashCode  ^
            humedad.hashCode ^
            luminosidad.hashCode^
            rgb.hashCode^
            tempMedio.hashCode^
            timeStamp.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other)||
    other is Germinador &&
      runtimeType == other.runtimeType &&
      temperatura == other.temperatura &&
      dew == other.dew &&
      humedad == other.humedad &&
      luminosidad == other.luminosidad &&
      rgb == other.rgb &&
      tempMedio == other.tempMedio &&
      timeStamp == other.timeStamp;
  }


  @override
  String toString() {
    return 'Germinador{ id: $id, temperatura: $temperatura, dew: $dew, humedad: $humedad, luminosidad: $luminosidad, rgb: $rgb, tempMedio: $tempMedio, timeStamp: $timeStamp }';
  }

  GerminadorEntity toEntity(){
    return GerminadorEntity(
      id: id,
      temperatura: temperatura,
      dew: dew,
      humedad: humedad,
      luminosidad: luminosidad,
      rgb: rgb,
      tempMedio: tempMedio,
      timeStamp: timeStamp,
    );
  }

  static Germinador fromEntity(GerminadorEntity entity){
    // print("FromEnity-: ${entity}");
    return Germinador(
        id: entity.id,
        temperatura: entity.temperatura,
        dew: entity.dew,
        humedad: entity.humedad,
        luminosidad: entity.luminosidad,
        rgb: entity.rgb,
        tempMedio: entity.tempMedio,
        timeStamp: entity.timeStamp,
    );
  }
}