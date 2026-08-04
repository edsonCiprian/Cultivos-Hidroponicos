import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/loading_indicator.dart';
import 'new_sensor_item.dart';

class FilteredSensors extends StatelessWidget {
  final String path;
  const FilteredSensors({Key? key, this.path = 'plantas'}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensoresBloc, SensoresState>(
      builder: (context, state) {
        if (state is LoadingSensoresState) {
          return LoadingIndicator();
        }
        else if (state is LoadedSensoresState) {
          final sensoresData = state.sensoresData;
          if (sensoresData.isEmpty) {
            return const Expanded(
              child: Center(child: Text('Sin registros')),
            );
          }
          // Solo el registro más reciente (ordenado por timestamp desc en el repo)
          final latest = sensoresData.first;
          return Expanded(
            child: ListView(
              children: [
                SensorItemsTest(germinadorCollection: latest),
              ],
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
