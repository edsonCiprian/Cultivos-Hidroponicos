import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/blocs.dart';
import '../configuraciones/sensores_settings.dart';

class ConfigHomePage extends StatefulWidget {
  const ConfigHomePage({Key? key}) : super(key: key);

  @override
  State<ConfigHomePage> createState() => _ConfigHomePageState();
}

class _ConfigHomePageState extends State<ConfigHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Ajustes", style: TextStyle(color: Colors.black)),
          //backgroundColor:const  Color(0xffd9eafc),
          backgroundColor: const Color(0xffffffff),
          elevation: 0,
      ),
      body:

      ListView(
        
        children:  <Widget>[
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
          _generatedCard("Configuraciones", "Modo de trabajo, Rango de Sensores", Icons.settings),
          _generatedCard("Sensores", "Lista de Sensores", Icons.sensors),
          _generatedCard("Actuadores", "Elementos accionables", Icons.workspace_premium),
          _generatedCard("Soluciones Nutritivas", "Soluciones N. - Acidos - Nivel de agua", Icons.water_drop_outlined),
          _generatedCard("Sensar datos", "Obtener datos desde los sensores", Icons.sensors_sharp),
          _generatedCard("Estado del servidor", "Raspberry - Arduino", Icons.wifi),
          _generatedCard("Reportes", "Variables fisicas, Soluciones N, Acidos, ", Icons.bar_chart),
          // _generatedCard("Nivel de Agua", "Litros restantes", Icons.water_drop),
        ],
      ),
    );
  }

   _generatedCard(String title, String subtitle, IconData icono){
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
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SensoresRange()));
      },
    );
  }
}
