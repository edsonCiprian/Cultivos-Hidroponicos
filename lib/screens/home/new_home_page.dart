import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydro_app/bloc/censar_datos/censar_datos_bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/censar_datos_button.dart';
import '../../widgets/reportes/grafico.dart';
import '../../widgets/reportes/selector.dart';
import '../../widgets/reportes/test.dart';
import '../reportes_sensores/filtered_sensor.dart';

class HomePage1 extends StatelessWidget {
  //Constructor
    const HomePage1({Key? key,
    }) :super(key: key);

  static Page page() => const MaterialPage<void>(child: HomePage1());
  @override
  Widget build(BuildContext context) {
    Bloc.observer = AppblocObserver();
    final RtdbSensoresRepository _rtdbSensoresRepository =  RtdbSensoresRepository();
    Germinador germinador = Germinador();
    // final texttheme = Theme.of(context).textTheme;
    final user = context.select((AppBloc bloc) => bloc.state.user);

    return Scaffold(
        appBar: AppBar(
          title: const Text("Home"),
          actions: <Widget>[
            IconButton(
              key:  const Key('homePage_logout_iconButton'),
              icon: const Icon(Icons.exit_to_app),
              onPressed: () => context.read<AppBloc>().add(AppLogoutRequested()),
            )
          ],
        ),
        drawer: _getDrawer(context),
      /*body: Actuadores(),
      SplashScreen(),*/
      body: MultiBlocProvider(
        providers: [
          BlocProvider<SelectReportBloc>(
            create: (context) => SelectReportBloc(sensoresBloc: context.read<SensoresBloc>()),
          ),
          BlocProvider<CensarDatosBloc>(
            create: (context) => CensarDatosBloc(),
          ),
        ],
          child: SafeArea(
                  child: Column(
                    children: [
                      SelectorDeFechas(),
                      GraficoReportes(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ListaReportes1(),
                          ElevatedButton(
                            onPressed: () {

                                _rtdbSensoresRepository.enviarPeticionLectura(1);


                            },
                            child: const Text("Censar"),
                          )
                        ],
                      ),
                      BlocBuilder<SelectReportBloc,SelectReportState>(
                          builder: (context, state){
                          if(state is ListaDeReportesCargado){
                            print("Path del reporte****");
                            print(state.path);
                            context.read<SensoresBloc>().add(LoadSensores(state.path));
                            return FilteredSensors(path: state.path,);
                          }
                          else{
                            return FilteredSensors(path: "germinador",);
                          }
                        }
                      ),


                    ],
            ),
          ),
        ),

        /*bottomNavigationBar: BottomAppBar(
          notchMargin: 8.0,
          shape: CircularNotchedRectangle(

          ),
          child: Row(
            mainAxisSize:  MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _bottonAction(Icons.person),
              _bottonAction(Icons.sensors),
              SizedBox(width: 48,),
              _bottonAction(Icons.report),
              _bottonAction(Icons.settings),

            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
        floatingActionButton: FloatingActionButton(
          onPressed: (){},
          child: Text('R',
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold
          ),),
        ),*/

    );
  }
  Widget _bottonAction(IconData icono){
    return InkWell(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Icon(icono),
      ),
      //onTap: (){},
      onTap: (){},
    );
  }
  Widget  _getDrawer(BuildContext context) {
    final user1 = context.select((AppBloc bloc) => bloc.state.user);
    return Drawer(
      child: ListView(
        children: <Widget>[
          UserAccountsDrawerHeader(
              accountName: Text(user1.name?? ''),
              accountEmail: Text(user1.email??''),
              currentAccountPicture: Image(image: NetworkImage(user1.photo??'')),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.lightBlueAccent,
                    Colors.blue
                  ]
                )
              ),
          ),
          ListTile(
            title: Text("Inicio"),
            leading: Icon(Icons.home),
            onTap: ()=>Navigator.pop(context),
          ),
          ListTile(
            title: Text("Sensores"),
            leading: Icon(Icons.sensors),

              // context.read<SensoresBloc>().add(LoadSensores());},

          ),
          ListTile(
            title: Text("Actuadores"),
            leading: Icon(Icons.sensors_rounded),
          ),
          ListTile(
            title: Text("Reporte"),
            leading: Icon(Icons.report),
          )
        ],
      ),
    );
  }

}
