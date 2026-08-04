import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

import '../../bloc/login/login_bloc.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  static const Color _brandGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        if (state.status.isInProgress) {
          return const SizedBox(
            height: 48,
            child: Center(child: CircularProgressIndicator(color: _brandGreen)),
          );
        }

        return SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _brandGreen,
              disabledBackgroundColor: Colors.grey.shade400,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: state.isValid
                ? () => context.read<LoginBloc>().add(const LoginSubmitted())
                : null,
            child: const Text(
              'Iniciar sesión',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
          ),
        );
      },
    );
  }
}
