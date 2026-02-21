import 'package:authentication_repository/authentication_repository.dart';
import 'package:flow_builder/flow_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';
import '../../bloc/blocs.dart';
import '../../routes/routes.dart';

class NewApp extends StatelessWidget {
  //Atributos
  final AuthenticationRepository _repositorioAutenticacion;

  const NewApp({
    Key? key,
    required AuthenticationRepository repositorioAutenticacion,
  }) : _repositorioAutenticacion = repositorioAutenticacion,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    final RtdbSensoresRepository _rtdbSensoresRepository = RtdbSensoresRepository();

    return RepositoryProvider.value(
        value: _repositorioAutenticacion,
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_)=> AppBloc(
                  repositorioAutenticacion: _repositorioAutenticacion),
            ),
            BlocProvider(
                create: (_) => SensoresBloc(
                  sensoresRepository: _rtdbSensoresRepository,
                )
            ),
          //   BlocProvider(
          //     create: (_) =>SensoresStatusBloc(
          //         sensoresRepository: _rtdbSensoresRepository),
          //   ),
          //   BlocProvider(
          //     create: (_) => CrudFirestoreBloc(sensoresRepository: _rtdbSensoresRepository),
          //   ),
          //   BlocProvider(
          //       create:(_)=> SensorRangeSettingsBloc()),
          //   BlocProvider(create: (_)=>NutrientSolutionBloc()),
          ],

          child: const AppView(),
        ),
    );
  }
}

class AppView extends StatelessWidget {
  const AppView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FlowBuilder<AppStatus>(
        state: context.select((AppBloc bloc) => bloc.state.status),
        onGeneratePages: onGenerateAppViewPages,
      ),
    );
  }
}
