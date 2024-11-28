
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:formz/formz.dart';

import '../../bloc/login/login_bloc.dart';


class GoogleLoginButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        if (state.status.isInProgress) {
          return const CircularProgressIndicator();
        } else {
          return ElevatedButton.icon(
            label: const Text(
              'Continuar con Google',
              style: TextStyle(color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(180, 10),
              // primary: Colors.blue, // Color azul que suele representar a Google
              // onPrimary: Colors.white,
              // backgroundColor: Colors.blue,
              backgroundColor: Color(0xff003366),
              elevation: 2,
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            icon: const Icon(FontAwesomeIcons.google, color: Colors.white),
            onPressed: () => context.read<LoginBloc>().add(const LoginWithGoogle()),
          );
        }
      },
    );
  }
}

