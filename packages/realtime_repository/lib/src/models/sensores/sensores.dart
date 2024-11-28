
import 'package:uuid/uuid.dart';
import 'package:realtime_repository/src/entities/entities.dart';

import '../../../realtime_repository.dart';
import '../../realtime_repository.dart';

abstract class Sensores extends GenericCollection{
  final String id;
  final double temperatura;
  // final String timeStamp;
  Sensores({
    String? id,
    double? temperatura,
    // String? timeStamp
  }): this.temperatura = temperatura??-1,
          // this.timeStamp = timeStamp ?? '0',
          this.id =id ?? Uuid().v4();

  Sensores copyWith();

  @override
  SensoresEntity toEntity();
  /*fromEntity(SensoresEntity entity){
    return Sensores;
  }*/


}
abstract class SensoresInvernadero extends Sensores {
  // SensoresInvernadero(String? id, double? temperatura, String? timeStamp) : super(id, temperatura, timeStamp);
  SensoresInvernadero(String? id, double? temperatura) : super(id:id, temperatura: temperatura,);

}
