

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';



@immutable
class SensoresRangeSettings extends GenericCollection{
  //Atributos
  final String id;
  final SensorSettingRange? conductividadElectrica;
  final SensorSettingRange? humedad;
  final SensorSettingRange? lux;
  final SensorSettingRange? oxigenoDisuelto;
  final SensorSettingRange? potencialHidrogeno;
  final SensorSettingRange? tempAgua;
  final SensorSettingRange? tempMedio;

  // final String? co2;

  SensoresRangeSettings({
    String? id,
    SensorSettingRange? conductividadElectrica,
    SensorSettingRange? humedad,
    SensorSettingRange? lux,
    SensorSettingRange? oxigenoDisuelto,
    SensorSettingRange? potencialHidrogeno,
    SensorSettingRange? tempAgua,
    SensorSettingRange? tempMedio,
  }):   this.id = id?? Uuid().v4(),
        this.conductividadElectrica = conductividadElectrica,
        this.humedad = humedad,
        this.lux = lux,
        this.oxigenoDisuelto = oxigenoDisuelto,
        this.potencialHidrogeno = potencialHidrogeno,
        this.tempAgua = tempAgua,
        this.tempMedio = tempMedio;


  SensoresRangeSettings copyWith({
    String? id,
    SensorSettingRange? conductividadElectrica,
    SensorSettingRange? humedad,
    SensorSettingRange? lux,
    SensorSettingRange? oxigenoDisuelto,
    SensorSettingRange? potencialHidrogeno,
    SensorSettingRange? tempAgua,
    SensorSettingRange? tempMedio,
  }){
    return SensoresRangeSettings(
      id: id,
      conductividadElectrica: conductividadElectrica?? this.conductividadElectrica,
      humedad: humedad?? this.humedad,
      lux: lux?? this.lux,
      oxigenoDisuelto: oxigenoDisuelto?? this.oxigenoDisuelto,
      potencialHidrogeno: potencialHidrogeno?? this.potencialHidrogeno,
      tempAgua: tempAgua?? this.tempAgua,
      tempMedio: tempMedio?? this.tempMedio
    );
  }

  int get hashCode {
    return conductividadElectrica.hashCode ^
    humedad.hashCode  ^
    lux.hashCode ^
    oxigenoDisuelto.hashCode^
    potencialHidrogeno.hashCode^
    tempAgua.hashCode^
    tempMedio.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other)||
        other is SensoresRangeSettings &&
            runtimeType == other.runtimeType &&
            conductividadElectrica == other.conductividadElectrica &&
            humedad == other.humedad &&
            lux == other.lux &&
            oxigenoDisuelto == other.oxigenoDisuelto &&
            potencialHidrogeno == other.potencialHidrogeno &&
            tempAgua == other.tempAgua &&
            tempMedio == other.tempMedio;
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, conductividadElectrica, humedad, lux, oxigenoDisuelto, potencialHidrogeno, tempAgua, tempMedio];


  @override
  String toString() {
    return 'SensoresRangeSettings { id: $id, conductividadElectrica: $conductividadElectrica, humedad: $humedad, lux: $lux, oxigenoDisuelto: $oxigenoDisuelto,'
        'potencialHidrogeno: $potencialHidrogeno, tempAgua:$tempAgua, tempMedio:$tempMedio }';
  }

  @override
  SensoresRangeSettingsEntity toEntity(){
    return SensoresRangeSettingsEntity(
      id: id,
      conductividadElectrica: conductividadElectrica,
      humedad: humedad,
      lux: lux,
      oxigenoDisuelto: oxigenoDisuelto,
      potencialHidrogeno: potencialHidrogeno,
      tempAgua: tempAgua,
      tempMedio: tempMedio,
    );
  }
  static SensoresRangeSettings fromEntity(SensoresRangeSettingsEntity entity){
    // print("FromEnity-: ${entity}");
    return SensoresRangeSettings(
      id: entity.id,
      conductividadElectrica: entity.conductividadElectrica,
      humedad: entity.humedad,
      lux: entity.lux,
      oxigenoDisuelto: entity.oxigenoDisuelto,
      potencialHidrogeno: entity.potencialHidrogeno,
      tempAgua: entity.tempAgua,
      tempMedio: entity.tempMedio,
    );
  }

}