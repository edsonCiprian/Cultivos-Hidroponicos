import 'package:authentication_repository/authentication_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/blocs.dart';
import 'login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);
  //Route
  static Page page() => const MaterialPage<void>(child: LoginPage());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context){
          return LoginBloc(
              repositorioAutenticacion:
              RepositoryProvider.of<AuthenticationRepository>(context),);
        },
        child: LoginForm(),
        // child: NewLoginForm(),
      ),
    );
  }
}
