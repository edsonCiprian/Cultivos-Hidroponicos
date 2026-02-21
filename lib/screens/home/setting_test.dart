import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';


import '../../bloc/blocs.dart';
import '../configuraciones/actuators_settings.dart';
import '../configuraciones/raspberry_server_settings.dart';
import '../configuraciones/sensores_details.dart';
import '../configuraciones/sensores_settings.dart';
import '../configuraciones/soluciones_nutritivas.dart';

class ConfigHomePageTest extends StatefulWidget {
  const ConfigHomePageTest({Key? key}) : super(key: key);

  @override
  State<ConfigHomePageTest> createState() => _ConfigHomePageState();
}

class _ConfigHomePageState extends State<ConfigHomePageTest> {
  final RtdbSensoresRepository _rtdbSensoresRepository = RtdbSensoresRepository();
  final List<List> label_inputs = [["Configuraciones", "Modo de trabajo, Rango de Sensores"],
                            ["Sensores", "Lista de Sensores"],
                            ["Actuadores", "Elementos accionables"],
                            ["Soluciones Nutritivas", "Soluciones N. - Acidos - Nivel de agua"],
                            ["Sensar datos", "Obtener datos desde los sensores"],
                            ["Estado del servidor", "Raspberry - Arduino"],
                            ["Reportes", "Variables fisicas, Soluciones N, Acidos"],
                            ["Nivel de Agua", "Litros restantes"],
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajustes -- TEST", style: TextStyle(color: Colors.black)),
        //backgroundColor:const  Color(0xffd9eafc),
        backgroundColor: const Color(0xffffffff),
        elevation: 0,
      ),
      body:

      Column(
            children: [
              Card(
                margin: const EdgeInsets.all(10),
                elevation: 1,
                child: BlocBuilder<AppBloc, AppState>(
                  builder: (context, state) {
                    return ListTile(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.black,width: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      trailing: Icon(Icons.person, size: 40,),
                      title: Text(state.user.name.toString()),
                      subtitle: Text(state.user.email.toString()),
                    );
                  },
                ),
              ),
              Expanded(
                        child: ListView.builder(
                          itemCount: 7,
                          itemBuilder: (context, index){
                            return _generatedCard(label_inputs[index][0], label_inputs[index][1], index);
                          },
                        ),
                      ),
            ],
          ),
    );
  }

  _generatedCard(String title, String subtitle, int index){
    var icono = _generate_Icon(index);
    return  InkWell(
      child: Card(
        //shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero,),
        elevation: 1,
        //shadowColor: Color(),
        margin: const EdgeInsets.all(3),
        color: Colors.white,
        child: ListTile(
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.black,width: 0.01),
            borderRadius: BorderRadius.circular(20),

          ),
          leading: Icon(icono),
          title: Text(title),
          subtitle: Text(subtitle),
        ),
      ),
      onTap: (){
        if(index == 0) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (_) => CrudFirestoreBloc(
                      sensoresRepository: _rtdbSensoresRepository,
                    ),
                  ),
                  BlocProvider(
                    create: (_) => SensorRangeSettingsBloc(),
                  ),
                ],
                child: const SensoresRange(),
              ),
            ),
          );
        }else if(index==1){
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => const SensoresDetails()));
        }else if(index == 2){
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => const ActuatorsDetails()));
        }else if(index == 3){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (_) => CrudFirestoreBloc(
                      sensoresRepository: _rtdbSensoresRepository,
                    ),
                  ),
                  BlocProvider(
                    create: (_) => NutrientSolutionBloc(),
                  ),
                ],
                child: const NutrientSolutionScreen(),
              ),
            ),
          );
        }else if(index == 4){
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => const NutrientSolutionScreen()));
        }else if(index == 5){
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => const RaspberryAndArduino()));
        }

      },

    );
  }
  IconData _generate_Icon(index){
    switch(index){
      case 0: {return Icons.settings;}break;
      case 1: {return Icons.sensors;}break;
      case 2: {return Icons.workspace_premium;}break;
      case 3: {return Icons.water_drop_outlined;}break;
      case 4: {return Icons.sensors_sharp;}break;
      case 5: {return Icons.wifi;}break;
      case 6: {return Icons.bar_chart;}break;
      case 7: {return Icons.water_drop;}break;
      default :{return Icons.settings;}break;
    }
  }
}
