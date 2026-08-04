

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
  //final SensorSettingRange? tempMedio;
  final int? periodoEspera;
  final int? tiempoRecirculacionPrincipal;
  final int? tiempoRecirculacionMezcla;
  final Timestamp? timestamp;
  // final String? co2;

  SensoresRangeSettings({
    String? id,
    SensorSettingRange? conductividadElectrica,
    SensorSettingRange? humedad,
    SensorSettingRange? lux,
    SensorSettingRange? oxigenoDisuelto,
    SensorSettingRange? potencialHidrogeno,
    SensorSettingRange? tempAgua,
    int? periodoEspera,
    int? tiempoRecirculacionPrincipal,
    int? tiempoRecirculacionMezcla,
    Timestamp? timestamp,
  }):
      this.id = id?? Uuid().v4(),
      this.conductividadElectrica = conductividadElectrica,
      this.humedad = humedad,
      this.lux = lux,
      this.oxigenoDisuelto = oxigenoDisuelto,
      this.potencialHidrogeno = potencialHidrogeno,
      this.tempAgua = tempAgua,
      this.periodoEspera = periodoEspera ?? 0,
      this.tiempoRecirculacionPrincipal = tiempoRecirculacionPrincipal ?? 0,
      this.tiempoRecirculacionMezcla = tiempoRecirculacionMezcla ?? 0,
      this.timestamp = timestamp ?? Timestamp.now();

  SensoresRangeSettings copyWith({
    String? id,
    SensorSettingRange? conductividadElectrica,
    SensorSettingRange? humedad,
    SensorSettingRange? lux,
    SensorSettingRange? oxigenoDisuelto,
    SensorSettingRange? potencialHidrogeno,
    SensorSettingRange? tempAgua,
    int? periodoEspera,
    int? tiempoRecirculacionPrincipal,
    int? tiempoRecirculacionMezcla,
    Timestamp? timestamp,
  }){
    return SensoresRangeSettings(
      id: id,
      conductividadElectrica: conductividadElectrica?? this.conductividadElectrica,
      humedad: humedad?? this.humedad,
      lux: lux?? this.lux,
      oxigenoDisuelto: oxigenoDisuelto?? this.oxigenoDisuelto,
      potencialHidrogeno: potencialHidrogeno?? this.potencialHidrogeno,
      tempAgua: tempAgua?? this.tempAgua,
      periodoEspera: periodoEspera?? this.periodoEspera,
      tiempoRecirculacionPrincipal: tiempoRecirculacionPrincipal?? this.tiempoRecirculacionPrincipal,
      tiempoRecirculacionMezcla: tiempoRecirculacionMezcla?? this.tiempoRecirculacionMezcla,
      timestamp: timestamp?? this.timestamp,
    );
  }

  int get hashCode {
    return conductividadElectrica.hashCode ^
    humedad.hashCode  ^
    lux.hashCode ^
    oxigenoDisuelto.hashCode^
    potencialHidrogeno.hashCode^
    tempAgua.hashCode^
    periodoEspera.hashCode^
    tiempoRecirculacionPrincipal.hashCode^
    tiempoRecirculacionMezcla.hashCode^
    timestamp.hashCode;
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
          periodoEspera == other.periodoEspera &&
          tiempoRecirculacionPrincipal == other.tiempoRecirculacionPrincipal &&
          tiempoRecirculacionMezcla == other.tiempoRecirculacionMezcla &&
          timestamp == other.timestamp;
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, conductividadElectrica, humedad, lux, oxigenoDisuelto, potencialHidrogeno, tempAgua, periodoEspera, tiempoRecirculacionPrincipal, tiempoRecirculacionMezcla, timestamp];


  @override
  String toString() {
    return 'SensoresRangeSettings { id: $id, conductividadElectrica: $conductividadElectrica, humedad: $humedad, lux: $lux, oxigenoDisuelto: $oxigenoDisuelto,'
        'potencialHidrogeno: $potencialHidrogeno, tempAgua:$tempAgua, periodoEspera: $periodoEspera, tiempoRecirculacionPrincipal: $tiempoRecirculacionPrincipal,tiempoRecirculacionMezcla: $tiempoRecirculacionMezcla, timestamp: $timestamp }';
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
      periodoEspera: periodoEspera,
      tiempoRecirculacionPrincipal: tiempoRecirculacionPrincipal,
      tiempoRecirculacionMezcla: tiempoRecirculacionMezcla,
      timestamp: timestamp,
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
      periodoEspera: entity.periodoEspera,
      tiempoRecirculacionPrincipal: entity.tiempoRecirculacionPrincipal,
      tiempoRecirculacionMezcla: entity.tiempoRecirculacionMezcla,
      timestamp: entity.timestamp,
    );
  }

  /// Compara lecturas de plantas contra los rangos configurados.
  /// Si un rango no está configurado (0/0), se ignora ese sensor.
  bool isPlantHealthy(Plantas plant) {
    final checks = <bool>[
      if (potencialHidrogeno?.isConfigured == true)
        potencialHidrogeno!.contains(plant.potencialHidrogeno ?? 0),
      if (oxigenoDisuelto?.isConfigured == true)
        oxigenoDisuelto!.contains(plant.oxigenoDisuelto ?? 0),
      if (conductividadElectrica?.isConfigured == true)
        conductividadElectrica!.contains(plant.conductividadElectrica ?? 0),
      if (tempAgua?.isConfigured == true)
        tempAgua!.contains(plant.temperatura),
    ];
    if (checks.isEmpty) {
      return plant.estadoPlanta ?? true;
    }
    return checks.every((ok) => ok);
  }

  SensorSettingRange? rangeFor(String key) {
    switch (key) {
      case 'conductividadElectrica':
        return conductividadElectrica;
      case 'humedad':
        return humedad;
      case 'lux':
        return lux;
      case 'oxigenoDisuelto':
        return oxigenoDisuelto;
      case 'potencialHidrogeno':
        return potencialHidrogeno;
      case 'tempAgua':
        return tempAgua;
      default:
        return null;
    }
  }
}