

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:uuid/uuid.dart';

class SensorSettingRange extends Equatable{
  final double ? valorMinimo;
  final double ? valorMaximo;

  const SensorSettingRange({
    double? valorMinimo,
    double? valorMaximo,
  }):this.valorMinimo = valorMinimo ?? 0,
     this.valorMaximo = valorMaximo ?? 0;

  Map<String,dynamic> toJson(){
    return{
      'valorMinimo': this.valorMinimo,
      'valorMaximo': this.valorMaximo,
    };
  }
  static  const empty =  SensorSettingRange(valorMinimo: 0, valorMaximo: 0);
  bool get isEmpty => this !=SensorSettingRange.empty;
  bool get isNotEmpty => this != SensorSettingRange.empty;
  static SensorSettingRange fromJson(Map<String, dynamic> sensorMap) {
    final min = (sensorMap['valorMinimo'] as num?)?.toDouble()
        ?? (sensorMap['min_value'] as num?)?.toDouble()
        ?? 0.0;
    final max = (sensorMap['valorMaximo'] as num?)?.toDouble()
        ?? (sensorMap['max_value'] as num?)?.toDouble()
        ?? 0.0;
    return SensorSettingRange(valorMinimo: min, valorMaximo: max);
  }

  bool get isConfigured =>
      valorMinimo != null &&
      valorMaximo != null &&
      !(valorMinimo == 0 && valorMaximo == 0);

  bool contains(double value) {
    if (!isConfigured) return true;
    return value >= (valorMinimo ?? value) && value <= (valorMaximo ?? value);
  }

  Map<String, Object?> toDocument(){
    return {
      'valorMinimo': valorMinimo,
      'valorMaximo': valorMaximo,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [valorMinimo, valorMaximo];


}
class SensoresRangeSettingsEntity extends GenericEntity{
  //Atributos
  final String id;
  final SensorSettingRange? conductividadElectrica;
  final SensorSettingRange? humedad;
  final SensorSettingRange? lux;
  final SensorSettingRange? oxigenoDisuelto;
  final SensorSettingRange? potencialHidrogeno;
  final SensorSettingRange? tempAgua; //invernadero
  //final SensorSettingRange? tempMedio;
  final int? periodoEspera;
  final int? tiempoRecirculacionPrincipal;
  final int? tiempoRecirculacionMezcla;
  final double? capacidadAgua;
  final double? solucionNutritiva;
  final Timestamp? timestamp;

  SensoresRangeSettingsEntity({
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
    double? capacidadAgua,
    double? solucionNutritiva,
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
      this.capacidadAgua = capacidadAgua ?? 0,
      this.solucionNutritiva = solucionNutritiva ?? 0,
      this.timestamp = timestamp ?? Timestamp.now();

  static SensoresRangeSettingsEntity empty = SensoresRangeSettingsEntity(id: '');
  bool get isEmpty => this == SensoresRangeSettingsEntity.empty;
  bool get isNotEmpty => this != SensoresRangeSettingsEntity.empty;

  Map<String, Object?> toJson() {
    return {
      'id':this.id,
      'conductividadElectrica': this.conductividadElectrica,
      'humedad': this.humedad,
      'lux' : this.lux,
      'oxigenoDisuelto': this.oxigenoDisuelto,
      'potencialHidrogeno': this.potencialHidrogeno,
      'tempAgua': this.tempAgua,
      'periodoEspera': this.periodoEspera,
      'tiempoRecirculacionPrincipal': this.tiempoRecirculacionPrincipal,
      'tiempoRecirculacionMezcla': this.tiempoRecirculacionMezcla,
      'timestamp': this.timestamp,
      'capacidadAgua': this.capacidadAgua,
      'solucionNutritiva': this.solucionNutritiva,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, conductividadElectrica, humedad, lux, oxigenoDisuelto, potencialHidrogeno, tempAgua, periodoEspera, tiempoRecirculacionPrincipal, tiempoRecirculacionMezcla, timestamp];


  @override
  String toString() {
    return 'SensoresRangeSettingsEntity { id: $id, conductividadElectrica: $conductividadElectrica, humedad: $humedad, lux: $lux, oxigenoDisuelto: $oxigenoDisuelto,'
        'potencialHidrogeno: $potencialHidrogeno, tempAgua:$tempAgua, periodoEspera: $periodoEspera, tiempoRecirculacionPrincipal: $tiempoRecirculacionPrincipal,tiempoRecirculacionMezcla: $tiempoRecirculacionMezcla, timestamp: $timestamp }';
  }


  static SensoresRangeSettingsEntity fromJson(Map<String, Object> json) {
    return SensoresRangeSettingsEntity(
      id: json['id'] as String,
      conductividadElectrica: json['conductividadElectrica'] as SensorSettingRange,
      humedad: json['humedad'] as SensorSettingRange,
      lux: json['lux'] as SensorSettingRange,
      oxigenoDisuelto: json['oxigenoDisuelto'] as SensorSettingRange,
      potencialHidrogeno: json['potencialHidrogeno'] as SensorSettingRange,
      tempAgua: json['tempAgua'] as SensorSettingRange,
      periodoEspera: json['periodoEspera'] as int,
      tiempoRecirculacionPrincipal: json['tiempoRecirculacionPrincipal'] as int,
      tiempoRecirculacionMezcla: json['tiempoRecirculacionMezcla'] as int,
      timestamp: json['timestamp'] as Timestamp,
    );
  }

  static SensorSettingRange _rangeFrom(dynamic raw) {
    if (raw is Map) {
      return SensorSettingRange.fromJson(Map<String, dynamic>.from(raw));
    }
    return SensorSettingRange.empty;
  }

  static SensoresRangeSettingsEntity fromSnapshot(DocumentSnapshot snap) {
    final data = snap.data() as Map<String, dynamic>?;
    if (data == null) {
      throw Exception('Documento vacío: ${snap.id}');
    }
    return SensoresRangeSettingsEntity(
      id: data['id']?.toString() ?? snap.id,
      conductividadElectrica: _rangeFrom(data['conductividadElectrica']),
      humedad: _rangeFrom(data['humedad']),
      lux: _rangeFrom(data['lux']),
      oxigenoDisuelto: _rangeFrom(data['oxigenoDisuelto']),
      potencialHidrogeno: _rangeFrom(data['potencialHidrogeno']),
      tempAgua: _rangeFrom(data['tempAgua']),
      periodoEspera: (data['periodoEspera'] as num?)?.toInt() ?? 0,
      tiempoRecirculacionPrincipal:
          (data['tiempoRecirculacionPrincipal'] as num?)?.toInt() ?? 0,
      tiempoRecirculacionMezcla:
          (data['tiempoRecirculacionMezcla'] as num?)?.toInt() ?? 0,
      timestamp: data['timestamp'] is Timestamp
          ? data['timestamp'] as Timestamp
          : Timestamp.now(),
    );
  }
  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'conductividadElectrica': conductividadElectrica,
      'humedad': humedad,
      'lux': lux,
      'oxigenoDisuelto': oxigenoDisuelto,
      'potencialHidrogeno': potencialHidrogeno,
      'tempAgua': tempAgua,
      'periodoEspera': periodoEspera,
      'tiempoRecirculacionPrincipal': tiempoRecirculacionPrincipal,
      'tiempoRecirculacionMezcla': tiempoRecirculacionMezcla,
      'timestamp': timestamp,
    };
  }

  Map<String, Object?> toFBDocument() {
    print(conductividadElectrica!.toDocument());
    print(conductividadElectrica.toString());
    print(conductividadElectrica!.toJson());

    return {
      'id': id,
      'conductividadElectrica': conductividadElectrica!.toDocument(),
      'humedad': humedad!.toDocument(),
      'lux': lux!.toDocument(),
      'oxigenoDisuelto': oxigenoDisuelto!.toDocument(),
      'potencialHidrogeno': potencialHidrogeno!.toDocument(),
      'tempAgua': tempAgua!.toDocument(),
      'periodoEspera': periodoEspera.toString(),
      'tiempoRecirculacionPrincipal': tiempoRecirculacionPrincipal.toString(),
      'tiempoRecirculacionMezcla': tiempoRecirculacionMezcla.toString(),
      'timestamp': timestamp,
    };
  }
  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}