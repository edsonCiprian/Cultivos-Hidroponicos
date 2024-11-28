

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../realtime_repository.dart';



class MedioStatusEntity extends SensoresStatusEntity{
  //Atributos
  final bool? luz;
  // final String? co2;

  MedioStatusEntity({
    String? id,
    bool? luz,
    bool? temperatura,
  }):   this.luz = luz ?? false,
        super(id: id,temperatura: temperatura);

  static MedioStatusEntity empty = MedioStatusEntity(id: '');
  bool get isEmpty => this!= MedioStatusEntity.empty;
  bool get isNotEmpty => this != MedioStatusEntity.empty;


  Map<String, Object?> toJson() {
    return {
      'id': this.id,
      'luz':this.luz,
      'temperatura': this.temperatura,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, luz, temperatura];

  @override
  String toString() {
    return 'MedioStatusEntity { id: $id,luz: $luz, temperatura: $temperatura}';
  }

  static MedioStatusEntity fromJson(Map<String, Object> json) {
    return MedioStatusEntity(
      id: json['id'] as String,
      luz: json['luz'] as bool?,
      temperatura: json['temperatura'] as bool,
    );
  }

  static MedioStatusEntity fromSnapshot(DocumentSnapshot snap){
    final data = snap.data() as Map;

    if(data == null){
      return  throw Exception();
    }
    else{
      return MedioStatusEntity(
        id: data['id'],
        luz:  data['luz'] as bool,
        temperatura: (data['temperatura'] as bool),
      );
    }

  }

  Map<String, Object?> toDocument() {
    return {
      'id': id,
      'luz': luz,
      'temperatura': temperatura,
    };
  }

  @override
  // TODO: implement stringify
  bool? get stringify => throw UnimplementedError();

}

