import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:realtime_repository/realtime_repository.dart';


class SensorItems extends StatelessWidget {
  final Sensores germinadorCollection;

  const SensorItems({
    Key? key,
    required this.germinadorCollection,
  }) : super(key: key);
  /*const GerminadorItem({
    Key? key,
  }) : super(key: key);*/
  @override
  Widget build(BuildContext context) {
    // print(germinadorCollection.toString());
    print("Esto no se ejecuta");
    return Container(
      key: Key('__germinador_item_${germinadorCollection.id}'),
      child: _GenerarListaVariablesFisicas(germinadorCollection),

    );
  }


  Widget _GenerarListaVariablesFisicas(Sensores germinadorCollection){
    var germinadorMap = germinadorCollection.toEntity().toDocument() as Map;
    print('Germinador test ${germinadorMap}');
    var tamano = germinadorMap.length;
    print(tamano);
    return Column(
      children: _CreateSensorLabel(germinadorMap),

    );

  }
  List<Widget> _CreateSensorLabel(Map germinadorData){
    List<Widget> childs =[];
    germinadorData.forEach((key, value) {
      if(key !="id"){
        childs.add(_SensorItem(key.toString(), value.toString()));
      }
    });
    return childs;
  }
  Widget _SensorItem(String name, String valor) {
    Icon iconoDeSensor = _VerificarRegistro(name);
    String newValorToShow = _GenerarValorAMostrar(name, valor);
   return  new  ListTile(
      leading: iconoDeSensor,
      title: Text(
        name,
        style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.0,
        ),),
      subtitle: Text(newValorToShow),
      trailing: Container(
        width: 90,
        decoration: BoxDecoration(
            color: Colors.blueAccent.withOpacity(0.15),
            borderRadius: BorderRadius.circular(5.0)
        ),
        child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(newValorToShow,
              textAlign: TextAlign.right,
              style: TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0
              ),
            )),
      ),
      // subtitle: Text("34"),
    );
  }
  Icon _VerificarRegistro(String etiqueta){
    Icon icono;
    double _size = 28;
    switch (etiqueta){
      case "temperatura":
        {
          return Icon(FontAwesomeIcons.temperatureHigh, size: _size,color:Colors.lightBlueAccent);
        }break;
      case "humedad":{
        return Icon(FontAwesomeIcons.thermometerEmpty, size: _size, color:Colors.blueGrey);
      }break;
      case "luz":{
        return Icon(FontAwesomeIcons.sun, size: _size, color: Colors.amber,);
      }break;
      case "tempMedio":{
        return Icon(FontAwesomeIcons.thermometerEmpty, size: _size, color: Colors.lightBlueAccent,);
      }break;
      case "timeStamp":{
        return Icon(Icons.watch_later_outlined, size: _size, color: Colors.lightBlueAccent,);
      }break;
      default :{
       return Icon(Icons.sensors, size: _size);
      }break;
    }
  }

  String _GenerarValorAMostrar(String etiqueta, String valor){
    switch (etiqueta){
      case "temperatura":
        {
          return valor +" °C";
        }break;
      case "humedad":{
        return valor + " %";
      }break;
      case "luz":{
        return valor + " lux";
      }break;
      case "tempMedio":{
        return valor + " °C";
      }break;
      default :{
        return valor;
      }break;
    }
  }
}
