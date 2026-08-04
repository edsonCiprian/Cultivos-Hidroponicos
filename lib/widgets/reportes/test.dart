import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/blocs.dart';

class ListaReportes1 extends StatefulWidget {
  @override
  _ListaReportes1State createState() => _ListaReportes1State();
}

class _ListaReportes1State extends State<ListaReportes1> {
  String dropdownDefaultValue = 'Plantas';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectReportBloc, SelectReportState>(
      builder: (context, state) {
        return DropdownButton<String>(
          value: dropdownDefaultValue,
          underline: Container(height: 1, color: const Color(0xff03ae94)),
          icon: const Icon(Icons.expand_more, color: Color(0xff03ae94)),
          onChanged: (String? newValue) {
            if (newValue == null) return;
            setState(() {
              dropdownDefaultValue = newValue;
            });
            context
                .read<SelectReportBloc>()
                .add(LoadSelectedReport(dropdownDefaultValue));
          },
          items: <String>['Plantas', 'Tanque', 'Medio', 'Germinador']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          style: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        );
      },
    );
  }
}
