import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:uuid/uuid.dart';
import 'package:meta/meta.dart';
import '../../realtime_repository.dart';

@immutable
class MedioModels extends SensoresInvernadero{
  final double humedad;
  final double precipitacion;
  final String luz;

  MedioModels({
    String ? id,
    double? temperatura,
    double? humedad,
    double? precipitacion,
    String? luz,

  }):this.humedad = humedad ?? 0,
     this.precipitacion = precipitacion ?? 0,
     this.luz = luz?? '', super(id, temperatura);


  @override
  Sensores copyWith({
    double? temperatura, double?humedad,
    double? precipitacion, String?luz,
  }) {
    // TODO: implement copyWith
    return MedioModels(
      id: id,
      temperatura: temperatura?? this.temperatura,
      humedad: humedad ?? this.humedad,
      precipitacion: precipitacion ?? this.precipitacion,
      luz: luz ?? this.luz,

    );
  }

  @override
  // TODO: implement hashCode
  int get hashCode {
    return temperatura.hashCode^
          humedad.hashCode^
          precipitacion.hashCode^
          luz.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other)||
    other is MedioModels &&
    runtimeType == other.runtimeType &&
    temperatura == other.temperatura &&
    humedad == other.humedad &&
    luz == other.luz &&
    precipitacion == other.precipitacion;
  }

  @override
  String toString() {
    return 'Medio{ id: $id, temperatura: $temperatura, humedad: $humedad, luz: $luz, precipitacion: $precipitacion }';
  }

  @override
  MedioEntity toEntity() {
    // TODO: implement toEntity
    return MedioEntity(
      id: id,
      temperatura: temperatura,
      humedad: humedad,
      luz: luz,
      precipitacion: precipitacion,
    );
  }

  static MedioModels fromEntity(MedioEntity entity){
    return MedioModels(
      id: entity.id,
      temperatura: entity.temperatura,
      humedad: entity.humedad,
      precipitacion: entity.precipitacion,
      luz: entity.luz,

    );
  }

}