import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

import '../../bloc/blocs.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({Key? key}) : super(key: key);

  static const Color _brandGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpBloc, SignUpState>(
      listener: (context, state) {
        if (state.status.isSuccess) {
          Navigator.of(context).pop();
        } else if (state.status.isFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text('Error de Registro')),
            );
        }
      },
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _EmailInput(),
          SizedBox(height: 16),
          _PasswordInput(),
          SizedBox(height: 16),
          _ConfirmPasswordInput(),
          SizedBox(height: 24),
          _SignUpButton(),
        ],
      ),
    );
  }
}

InputDecoration _signUpInputDecoration({
  required String labelText,
  required IconData prefixIcon,
  String? helperText,
  String? errorText,
  Widget? suffixIcon,
}) {
  const brandGreen = Color(0xFF2E7D32);
  return InputDecoration(
    labelText: labelText,
    helperText: helperText,
    helperMaxLines: 2,
    prefixIcon: Icon(prefixIcon, color: brandGreen),
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: const Color(0xFFF5F7F5),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: brandGreen, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Colors.red),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Colors.red, width: 1.5),
    ),
    errorText: errorText,
  );
}

class _EmailInput extends StatelessWidget {
  const _EmailInput();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.email != current.email,
      builder: (context, state) {
        return TextField(
          key: const Key('signupForm_emailInput_textField'),
          onChanged: (email) =>
              context.read<SignUpBloc>().add(SignupEmailChanged(email)),
          keyboardType: TextInputType.emailAddress,
          decoration: _signUpInputDecoration(
            labelText: 'Correo',
            prefixIcon: Icons.email_outlined,
            errorText:
                state.email.displayError != null ? 'Correo inválido' : null,
          ),
        );
      },
    );
  }
}

class _PasswordInput extends StatefulWidget {
  const _PasswordInput();

  @override
  State<_PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<_PasswordInput> {
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.password != current.password,
      builder: (context, state) {
        return TextField(
          key: const Key('sigUpForm_passwordInput_textField'),
          onChanged: (password) =>
              context.read<SignUpBloc>().add(SignupPasswordChanged(password)),
          keyboardType: TextInputType.visiblePassword,
          obscureText: !_passwordVisible,
          decoration: _signUpInputDecoration(
            labelText: 'Contraseña',
            prefixIcon: Icons.lock_outline,
            helperText:
                'Mínimo 1 mayúscula, 1 número y 1 carácter especial',
            errorText: state.password.displayError != null
                ? 'Contraseña inválida'
                : null,
            suffixIcon: IconButton(
              icon: Icon(
                _passwordVisible ? Icons.visibility : Icons.visibility_off,
                color: Colors.grey.shade600,
              ),
              onPressed: () {
                setState(() => _passwordVisible = !_passwordVisible);
              },
            ),
          ),
        );
      },
    );
  }
}

class _ConfirmPasswordInput extends StatefulWidget {
  const _ConfirmPasswordInput();

  @override
  State<_ConfirmPasswordInput> createState() => _ConfirmPasswordInputState();
}

class _ConfirmPasswordInputState extends State<_ConfirmPasswordInput> {
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.password != current.password ||
          previous.confirmedPassword != current.confirmedPassword,
      builder: (context, state) {
        return TextField(
          key: const Key('signUpForm_confirmedPassword_textField'),
          onChanged: (confirmedPassword) => context
              .read<SignUpBloc>()
              .add(SignupConfirmedPasswordChanged(confirmedPassword)),
          obscureText: !_passwordVisible,
          decoration: _signUpInputDecoration(
            labelText: 'Confirmar contraseña',
            prefixIcon: Icons.lock_outline,
            errorText: state.confirmedPassword.displayError != null
                ? 'Contraseñas diferentes'
                : null,
            suffixIcon: IconButton(
              icon: Icon(
                _passwordVisible ? Icons.visibility : Icons.visibility_off,
                color: Colors.grey.shade600,
              ),
              onPressed: () {
                setState(() => _passwordVisible = !_passwordVisible);
              },
            ),
          ),
        );
      },
    );
  }
}

class _SignUpButton extends StatelessWidget {
  const _SignUpButton();

  static const Color _brandGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      builder: (context, state) {
        if (state.status.isInProgress) {
          return const SizedBox(
            height: 48,
            child: Center(
              child: CircularProgressIndicator(color: _brandGreen),
            ),
          );
        }

        return SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            key: const Key('signUpForm_continue_ElevantedButton'),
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
                ? () => context.read<SignUpBloc>().add(SignupSubmitted())
                : null,
            child: const Text(
              'Registrarse',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
          ),
        );
      },
    );
  }
}
