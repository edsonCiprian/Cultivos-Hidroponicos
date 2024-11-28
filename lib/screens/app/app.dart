import 'package:authentication_repository/authentication_repository.dart';
import 'package:flow_builder/flow_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';

import '../../bloc/app/app_bloc.dart';
import '../../routes/routes.dart';

class App extends StatelessWidget {
  //Atributos
  final AuthenticationRepository _repositorioAutenticacion;

  //Constructor
  const App({
    Key? key,
    required AuthenticationRepository repositorioAutenticacion,
  }) : _repositorioAutenticacion = repositorioAutenticacion,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: _repositorioAutenticacion,
      child: BlocProvider(
        create: (_) => AppBloc(
          repositorioAutenticacion: _repositorioAutenticacion,
        ),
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
      //theme: theme,
      home: FlowBuilder<AppStatus>(
        state: context.select((AppBloc bloc) => bloc.state.status),
        onGeneratePages: onGenerateAppViewPages,
      ),
    );
  }
}
