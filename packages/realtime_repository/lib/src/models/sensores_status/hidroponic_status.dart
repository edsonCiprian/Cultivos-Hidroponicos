
import 'package:realtime_repository/src/entities/sensor_status/medio_status_entity.dart';
import 'package:uuid/uuid.dart';
import 'package:meta/meta.dart';

import '../../../realtime_repository.dart';


@immutable
class HidroponicStatus extends SensoresStatus{
  final bool cePlantas;
  final bool ceTanque;
  final bool humedadMedio;
  final bool luzMedio;
  final bool odPlantas;
  final bool phPlantas;
  final bool phTanque;

  HidroponicStatus({
    String ? id,
    bool? cePlantas,
    bool? ceTanque,
    bool? humedadMedio,
    bool? luzMedio,
    bool? odPlantas,
    bool? phPlantas,
    bool? phTanque,

  }):this.cePlantas = cePlantas?? false,
      this.ceTanque = ceTanque ?? false,
      this.humedadMedio = humedadMedio ?? false,
      this.luzMedio = luzMedio ?? false,
      this.odPlantas = odPlantas ??false,
      this.phPlantas = phPlantas ?? false,
      this.phTanque = phTanque?? false,
      super(id: id,);


  @override
  HidroponicStatus copyWith({
    bool? cePlantas,
    bool? ceTanque,
    bool? humedadMedio,
    bool? luzMedio,
    bool? odPlantas,
    bool? phPlantas,
    bool? phTanque,
  }) {
    // TODO: implement copyWith
    return HidroponicStatus(
      id: id,
      cePlantas: cePlantas??this.cePlantas,
      ceTanque: ceTanque?? this.ceTanque,
      humedadMedio: humedadMedio?? this.humedadMedio,
      luzMedio: luzMedio?? this.luzMedio,
      odPlantas: odPlantas ?? this.odPlantas,
      phPlantas: phPlantas?? this.phPlantas,
      phTanque: phTanque ?? this.phTanque,


    );
  }

  @override
  // TODO: implement hashCode
  int get hashCode {
    return  cePlantas.hashCode^
            ceTanque.hashCode^
            humedadMedio.hashCode^
            luzMedio.hashCode^
            odPlantas.hashCode^
            phPlantas.hashCode^
            phTanque.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other)||
        other is HidroponicStatus &&
            runtimeType == other.runtimeType &&
            cePlantas == other.cePlantas &&
            ceTanque == other.ceTanque &&
            humedadMedio == other.humedadMedio &&
            luzMedio == other.luzMedio &&
            odPlantas == other.odPlantas &&
            phPlantas == other.phPlantas &&
            phTanque == other.phTanque ;
  }

  @override
  String toString() {
    return 'HydroponicStatus { id: $id, '
        'cePlantas: $cePlantas, '
        'ceTanque: $ceTanque,'
        'humedadMedio: $humedadMedio,'
        'luzMedio: $luzMedio,'
        'odPlantas: $odPlantas,'
        'phPlantas: $phPlantas,'
        'phTanque: $phTanque,'
        '}';
  }

  @override
  HydroponicStatusEntity toEntity() {
    // TODO: implement toEntity
    return HydroponicStatusEntity(
      cePlantas:cePlantas,
      ceTanque:ceTanque,
      humedadMedio:humedadMedio,
      luzMedio:luzMedio,
      odPlantas:odPlantas,
      phPlantas:phPlantas,
      phTanque:phTanque,
    );
  }

  static HidroponicStatus fromEntity(HydroponicStatusEntity entity){
    return HidroponicStatus(
      id: entity.id,
      cePlantas: entity.cePlantas,
      ceTanque: entity.ceTanque,
      humedadMedio: entity.humedadMedio,
      luzMedio: entity.luzMedio,
      odPlantas: entity.odPlantas,
      phPlantas: entity.phPlantas,
      phTanque: entity.phTanque

    );
  }

}