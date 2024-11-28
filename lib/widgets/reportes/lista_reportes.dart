import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:realtime_repository/realtime_repository.dart';

class ListaReportes extends StatefulWidget {

  @override
  _ListaReportesState createState() => _ListaReportesState();
}

class _ListaReportesState extends State<ListaReportes> {
  String dropdownDefaultValue = "Plantas";

  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      value: dropdownDefaultValue,
      icon: const Icon(Icons.graphic_eq,color: Colors.blueAccent,),
      onChanged: (String? newValue){
        setState((){
          dropdownDefaultValue = newValue!;
        });
      },

      items: <String>["Plantas","Tanque", "Medio", 'Germinador']
        .map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
      style: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}
