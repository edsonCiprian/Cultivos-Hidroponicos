
import 'package:uuid/uuid.dart';
import 'package:realtime_repository/src/entities/entities.dart';

import '../../realtime_repository.dart';

abstract class GenericCollection {
  final String id;
  // final String timeStamp;
  GenericCollection({
    String? id,
    // String? timeStamp
  }):
  // this.timeStamp = timeStamp ?? '0',
        this.id =id ?? Uuid().v4();

  GenericCollection copyWith();
  GenericEntity toEntity();

 /* static GenericCollection  fromEntity(GenericEntity entity){
    return  GenericCollection(id:entity.id);
  }*/


}

