
import 'package:realtime_repository/src/entities/sensor_status/medio_status_entity.dart';
import 'package:uuid/uuid.dart';
import 'package:meta/meta.dart';

import '../../../realtime_repository.dart';


@immutable
class MedioStatus extends SensoresStatus{
  final bool luz;

  MedioStatus({
    String ? id,
    bool? luz,
    bool? temperatura,
  }):this.luz = luz?? false, super(id: id, temperatura: temperatura);


  @override
  MedioStatus copyWith({
    bool? luz,
    bool?temperatura,
  }) {
    // TODO: implement copyWith
    return MedioStatus(
      id: id,
      luz: luz ?? this.luz,
      temperatura: temperatura?? this.temperatura,

    );
  }

  @override
  // TODO: implement hashCode
  int get hashCode {
    return luz.hashCode^temperatura.hashCode;
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return identical(this, other)||
        other is MedioStatus &&
            runtimeType == other.runtimeType &&
            luz == other.luz &&
            temperatura == other.temperatura ;
  }

  @override
  String toString() {
    return 'MedioStatus{ id: $id,luz: $luz, temperatura: $temperatura}';
  }

  @override
  MedioStatusEntity toEntity() {
    // TODO: implement toEntity
    return MedioStatusEntity(
      id: id,
      luz: luz,
      temperatura: temperatura,
    );
  }

  static MedioStatus fromEntity(MedioStatusEntity entity){
    return MedioStatus(
      id: entity.id,
      luz: entity.luz,
      temperatura: entity.temperatura,
    );
  }

}