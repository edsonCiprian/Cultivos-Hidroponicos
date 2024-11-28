import 'package:equatable/equatable.dart';

import 'package:uuid/uuid.dart';


class Ingredients extends Equatable{
  final String? nombre;
  final double? cantidad;
  final String? unidad;
  final double? vitaminaD;

  const Ingredients({
      String? nombre,
      double? cantidad,
      String? unidad,
      double? vitaminaD,
    }): this.nombre = nombre ?? "",
        this.cantidad = cantidad ?? 0,
        this.unidad = unidad ?? "",
        this.vitaminaD = vitaminaD ?? 0;

  Map<String,dynamic> toJson(){
    return{
      'nombre': this.nombre,
      'cantidad': this.cantidad,
      'unidad': this.unidad,
      'vitaminaD': this.vitaminaD
    };
  }

  static  const empty =  Ingredients(nombre: "", cantidad: 0, unidad: "");
  bool get isEmpty => this ==Ingredients.empty;
  bool get isNotEmpty => this != Ingredients.empty;

  static Ingredients fromJson(Map<String,dynamic> ingredientMap){
    return Ingredients(
      nombre : ingredientMap['nombre'].toString(),
      cantidad : double.tryParse(ingredientMap['cantidad'].toString()),
      unidad: ingredientMap['unidad'].toString(),
      vitaminaD: double.tryParse(ingredientMap['vitaminaD'].toString()),
    );
  }



  Map<String, Object?> toDocument(){
    return {
      'nombre': nombre,
      'cantidad': cantidad,
      'unidad': unidad,
      'vitaminaD': vitaminaD,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [nombre, cantidad, unidad, vitaminaD];
}


