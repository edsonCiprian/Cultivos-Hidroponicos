
import 'package:flow_builder/flow_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/loading_indicator.dart';
import 'new_sensor_item.dart';

class FilteredSensors extends StatelessWidget {
  final String path;
  const FilteredSensors({Key? key, this.path = "germinador"}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensoresBloc, SensoresState>(
      builder: (context, state) {
        if (state is LoadingSensoresState) {
          print("Me encuentro encerrado aqui");
          // context.select((SensoresBloc bloc) => bloc.add(LoadSensores(FilteredGerminador:bloc.)));
          context.read<SensoresBloc>().add(LoadSensores(path));
          return LoadingIndicator();

        }
        else if (state is LoadedSensoresState) {

          final sensoresData = state.sensoresData;
/* sensorres data
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Se cargaron ${sensoresData.length} sensores')),
            );
          });
  */
          print("Ejecuta Esto");
          print("Item selecionado ${sensoresData.length}");

          // return GerminadorItem();
          return Expanded(
              child: ListView.builder(

              itemCount: sensoresData.length,
              itemBuilder: (context, index) {
                final data = sensoresData[index];
                print("dataaaa ${data.toString()}");

                return SensorItemsTest(

                  germinadorCollection: data,

                );
              },
            ),
          );
        } else {
          return Container();
        }
      },
    );
  }
}
