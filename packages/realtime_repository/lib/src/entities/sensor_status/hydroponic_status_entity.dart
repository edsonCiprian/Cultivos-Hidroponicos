

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../realtime_repository.dart';


class HydroponicStatusEntity extends SensoresStatusEntity{
  //Atributos
  final bool? cePlantas;
  final bool? ceTanque;
  final bool? humedadMedio;
  final bool? luzMedio;
  final bool? odPlantas;
  final bool? phPlantas;
  final bool? phTanque;

  // final String? co2;

  HydroponicStatusEntity({
    String? id,
    bool? cePlantas,
    bool? ceTanque,
    bool? humedadMedio,
    bool? luzMedio,
    bool? odPlantas,
    bool? phPlantas,
    bool? phTanque,
  }): this.cePlantas = cePlantas?? false,
        this.ceTanque = ceTanque ?? false,
        this.humedadMedio = humedadMedio ?? false,
        this.luzMedio = luzMedio ?? false,
        this.odPlantas = odPlantas ??false,
        this.phPlantas = phPlantas ?? false,
        this.phTanque = phTanque?? false,
        super(id: id,);

  static HydroponicStatusEntity empty = HydroponicStatusEntity(id: '');
  bool get isEmpty => this!= HydroponicStatusEntity.empty;
  bool get isNotEmpty => this != HydroponicStatusEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'cePlantas': this.cePlantas,
      'ceTanque': this.ceTanque,
      'humedadMedio': this.humedadMedio,
      'luzMedio': this.luzMedio,
      'odPlantas': this.odPlantas,
      'phPlantas': this.phPlantas,
      'phTanque': this.phTanque,

    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id,   cePlantas,
                                    ceTanque,
                                    humedadMedio,
                                    luzMedio,
                                    odPlantas,
                                    phPlantas,
                                    phTanque,];


  @override
  String toString() {
    return 'HydroponicStatusEntity { id: $id, '
        'cePlantas: $cePlantas, '
        'ceTanque: $ceTanque,'
        'humedadMedio: $humedadMedio,'
        'luzMedio: $luzMedio,'
        'odPlantas: $odPlantas,'
        'phPlantas: $phPlantas,'
        'phTanque: $phTanque,'
        '}';
  }


  static HydroponicStatusEntity fromJson(Map<String, Object> json) {
    return HydroponicStatusEntity(
      id: json['id'] as String,
      cePlantas: json['cePlantas'] as bool,
      ceTanque: json['ceTanque'] as bool,
      humedadMedio: json['humedadMedio'] as bool,
      luzMedio: json['luzMedio'] as bool,
      odPlantas: json['odPlantas'] as bool,
      phPlantas: json['phPlantas'] as bool,
      phTanque: json['phTanque'] as bool,

    );
  }

  static HydroponicStatusEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){
      return  throw Exception();
    }
    else{
      return HydroponicStatusEntity(
        id: data['id'],
        cePlantas: data['cePlantas'],
        ceTanque: data['ceTanque'],
        humedadMedio: data['humedadMedio'],
        luzMedio: data['luzMedio'],
        odPlantas: data['odPlantas'],
        phPlantas: data['phPlantas'],
        phTanque: data['phTanque'],

      );
    }

  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'cePlantas': cePlantas,
      'ceTanque': ceTanque,
      'humedadMedio': humedadMedio,
      'luzMedio': luzMedio,
      'odPlantas': odPlantas,
      'phPlantas': phPlantas,
      'phTanque': phTanque,

    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}