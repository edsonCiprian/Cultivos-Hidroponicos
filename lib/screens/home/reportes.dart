import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydro_app/bloc/censar_datos/censar_datos_bloc.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/censar_datos_button.dart';
// import '../../widgets/reportes/grafico.dart';
import '../../widgets/reportes/selector.dart';
import '../../widgets/reportes/test.dart';
import '../reportes_sensores/filtered_sensor.dart';

class Reportes extends StatelessWidget {
  const Reportes({Key? key}) : super(key: key);

  static Page page() => const MaterialPage<void>(child: Reportes());

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SelectReportBloc>(
          create: (context) => SelectReportBloc(
            sensoresBloc: context.read<SensoresBloc>(),
          )..add(const LoadSelectedReport('Plantas')),
        ),
        BlocProvider<CensarDatosBloc>(
          create: (context) => CensarDatosBloc(),
        ),
      ],
      child: const _ReportesView(),
    );
  }
}

class _ReportesView extends StatelessWidget {
  const _ReportesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffd9eafc),
      appBar: AppBar(
        title: const Text('Reportes', style: TextStyle(color: Colors.black)),
        backgroundColor: const Color(0xffd9eafc),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            key: const Key('reportesPage_logout_iconButton'),
            icon: const Icon(Icons.exit_to_app, color: Colors.black54),
            onPressed: () => context.read<AppBloc>().add(AppLogoutRequested()),
          ),
        ],
      ),
      drawer: const _ReportesDrawer(),
      body: BlocListener<SelectReportBloc, SelectReportState>(
        listenWhen: (previous, current) => current is ListaDeReportesCargado,
        listener: (context, state) {
          if (state is ListaDeReportesCargado) {
            context.read<SensoresBloc>().add(LoadSensores(state.path));
          }
        },
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: SelectorDeFechas(),
              ),
              // GraficoReportes(),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    const Text(
                      'Fuente: ',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    ListaReportes1(),
                    const Spacer(),
                    BlocBuilder<SelectReportBloc, SelectReportState>(
                      builder: (context, state) {
                        final path = state is ListaDeReportesCargado
                            ? state.path
                            : 'plantas';
                        return CensarDatosButton(accion: path);
                      },
                    ),
                  ],
                ),
              ),
              BlocBuilder<SelectReportBloc, SelectReportState>(
                builder: (context, state) {
                  final path = state is ListaDeReportesCargado
                      ? state.path
                      : 'plantas';
                  return FilteredSensors(path: path);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportesDrawer extends StatelessWidget {
  const _ReportesDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = context.select((AppBloc bloc) => bloc.state.user);
    final photo = user.photo;
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(user.name ?? ''),
            accountEmail: Text(user.email ?? ''),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage:
                  photo != null && photo.isNotEmpty ? NetworkImage(photo) : null,
              child: photo == null || photo.isEmpty
                  ? const Icon(Icons.person, color: Color(0xff03ae94))
                  : null,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xffd9eafc), Color(0xff03ae94)],
              ),
            ),
          ),
          ListTile(
            title: const Text('Inicio'),
            leading: const Icon(Icons.home),
            onTap: () => Navigator.pop(context),
          ),
          const ListTile(
            title: Text('Sensores'),
            leading: Icon(Icons.sensors),
          ),
          const ListTile(
            title: Text('Actuadores'),
            leading: Icon(Icons.sensors_rounded),
          ),
          ListTile(
            title: const Text('Reporte'),
            leading: const Icon(Icons.report),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
