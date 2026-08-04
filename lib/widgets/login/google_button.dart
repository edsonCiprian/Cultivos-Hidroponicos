import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:formz/formz.dart';

import '../../bloc/login/login_bloc.dart';

class GoogleLoginButton extends StatelessWidget {
  const GoogleLoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        if (state.status.isInProgress) {
          return const SizedBox.shrink();
        }

        return SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF3C4043),
              side: BorderSide(color: Colors.grey.shade300),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            icon: const FaIcon(FontAwesomeIcons.google, size: 18),
            label: const Text(
              'Continuar con Google',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            onPressed: () =>
                context.read<LoginBloc>().add(const LoginWithGoogle()),
          ),
        );
      },
    );
  }
}
