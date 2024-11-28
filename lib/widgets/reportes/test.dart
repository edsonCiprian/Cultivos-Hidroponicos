import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:realtime_repository/realtime_repository.dart';

import '../../bloc/blocs.dart';

class ListaReportes1 extends StatefulWidget {
  @override
  _ListaReportes1State createState() => _ListaReportes1State();
}

class _ListaReportes1State extends State<ListaReportes1> {
  String dropdownDefaultValue = "Germinador";

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectReportBloc, SelectReportState>(
      builder: (context, state) {

          return DropdownButton(
            value: dropdownDefaultValue,
            // onTap: ()=>context.read<SelectReportBloc>().add(LoadSelectedReport(dropdownDefaultValue)),
            icon: const Icon(Icons.graphic_eq,color: Colors.blueAccent,),
            onChanged: (String? newValue){
              setState((){
                dropdownDefaultValue = newValue!;
                context.read<SelectReportBloc>().add(LoadSelectedReport(dropdownDefaultValue));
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
    );
  }
}
