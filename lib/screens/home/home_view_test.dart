import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';
import '../../bloc/blocs.dart';
import '../actuadores/actuatos_screen.dart';
import '../sensores/sensores_screen.dart';
import 'dashboard.dart';
import 'reportes.dart';
import 'setting_test.dart';


class HomeScreen12 extends StatelessWidget {
  const HomeScreen12({Key? key}) : super(key: key);

  static Page page() => const MaterialPage<void>(child: HomeScreen12());
  @override
  Widget build(BuildContext context) {
    return BlocProvider<BottonNavigationBloc>(
      create: (context)=> BottonNavigationBloc(),
      child:  HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
   HomeView({
    Key? key,
  }) : super(key: key);
  final RtdbSensoresRepository _rtdbSensoresRepository = RtdbSensoresRepository();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BottonNavigationBloc, BottonNavigationState>(
          builder: (context, state) {
            if (state.status == BottonNavigationStatus.settings) {
              return RepositoryProvider<SensoresRepository>.value(
                value: _rtdbSensoresRepository,
                child: const DashboardPage(),
              );
            } else if (state.status == BottonNavigationStatus.sensors) {
              return BlocProvider(create: (_) => CrudFirestoreBloc(sensoresRepository: _rtdbSensoresRepository), child: const SensoresGridView(),);
            } else if (state.status == BottonNavigationStatus.report) {
              return const Reportes();
            }else if (state.status == BottonNavigationStatus.actuators) {
              return BlocProvider(
                create: (_) => CrudFirestoreBloc(
                  sensoresRepository: _rtdbSensoresRepository,
                ),
                child: const ActuatorsGridView(),
              );
            }else if (state.status == BottonNavigationStatus.home) {
              return ConfigHomePageTest();
              // return NutrientSolutionScreen();
            }
            return Container();
          }),
      bottomNavigationBar: CustomBottonNavBar(),
    );
  }
}

class CustomBottonNavBar extends StatelessWidget {
  const CustomBottonNavBar({
    Key? key,
  }) : super(key: key);
  final int index = 0;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottonNavigationBloc, BottonNavigationState>(
      //buildWhen: (previous, current ) => previous.status != current.status,
      builder: (context, state) {
        return BottomNavigationBar(
          elevation: 0,
          currentIndex: state.index,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          selectedFontSize: 15,
          unselectedFontSize: 12,
          backgroundColor: Colors.black,

          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.settings, color: Colors.white,), label: "Ajustes"),
            BottomNavigationBarItem(icon: Icon(Icons.sensors, color: Colors.white), label: "Sensores"),
            BottomNavigationBarItem(icon: Icon(Icons.report, color: Colors.white), label: "Reportes"),
            BottomNavigationBarItem(icon: Icon(Icons.edgesensor_high_sharp, color: Colors.white), label: "Actuadores"),
            BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.white), label: "Inicio"),
          ],

          onTap: (index) {
            if (index == 0) {
              context.read<BottonNavigationBloc>().add(BottonNavigationSettingsChangedEvent(BottonNavigationStatus.settings));
            } else if (index == 1) {
              context.read<BottonNavigationBloc>().add(BottonNavigationSensorsChangedEvent(BottonNavigationStatus.sensors));
            } else if (index == 2) {
              context.read<BottonNavigationBloc>().add(BottonNavigationReportChangedEvent(BottonNavigationStatus.report));
            }else if (index == 3) {
              context.read<BottonNavigationBloc>().add(BottonNavigationActuatorsChangedEvent(BottonNavigationStatus.actuators));
            }else if (index == 4) {
              context.read<BottonNavigationBloc>().add(BottonNavigationHomeChangedEvent(BottonNavigationStatus.home));
            }
          },
        );
      },
    );

  }
}