import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:formz/formz.dart';

import '../../bloc/blocs.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpBloc,SignUpState>(
        listener: (context, state){
          if (state.status.isSuccess){
            Navigator.of(context).pop();
          }
          else if(state.status.isFailure){
            ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text('Error de Registro'),
                    duration: Duration(milliseconds: 300),),
                );
          }
        },
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const SizedBox(height: 20),
              _EmailInput(),
              const SizedBox(height: 16),
              _PasswordInput(),
              const SizedBox(height: 16),
              _ConfirmPasswordInput(),
              const SizedBox(height: 16),
              _SignUpButton(),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmailInput extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc,SignUpState>(
        buildWhen: (previous, current) => previous.email != current.email,
        builder: (context, state){
          return TextField(
            key: const Key('signupForm_emailInput_textField'),
            onChanged: (email) => context.read<SignUpBloc>().add(SignupEmailChanged(email)),
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(

              // prefixIcon: Icon(Icons.email, color: Colors.orangeAccent),
              border: OutlineInputBorder(

                borderRadius: BorderRadius.circular(25),
              ),
              fillColor: Color(0xffDFDFDF),
              filled: true,
              labelText: 'Correo',
              errorText: state.email.displayError != null ? 'Correo inválido' : null,
            ),
          );
        },
    );
  }
}

class _PasswordInput extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current)=> previous.password != current.password,
      builder: (context, state){
        return TextField(
          key: const Key('sigUpForm_passwordInput_textField'),
          onChanged: (password)=>context.read<SignUpBloc>().add(SignupPasswordChanged(password)),
          keyboardType: TextInputType.emailAddress,
          obscureText: true,
          decoration: InputDecoration(
            // prefixIcon: Icon(Icons.lock, color: Colors.orangeAccent),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            fillColor: Colors.white,
            filled: true,
            labelText: 'Contraseña',
            helperText: 'La contraseña debe contener como mínimo 1 mayúscula, 1 número, y un caracter especial',
            errorText: state.password.displayError != null ? 'contraseña incorrecta' : null,
          ),
        );
      },
    );
  }
}

class _ConfirmPasswordInput extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.password != current.password ||
          previous.confirmedPassword != current.confirmedPassword,
      builder: (context, state){
        return TextField(
          key: const Key('signUpForm_confirmedPassword_textField'),
          onChanged: (confirmedPassword)=> context.read<SignUpBloc>().add(SignupConfirmedPasswordChanged(confirmedPassword)),
          obscureText: true,
          decoration: InputDecoration(
            // prefixIcon: Icon(Icons.lock_outline, color: Colors.orangeAccent),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            fillColor: Colors.white,
            filled: true,
            labelText: 'Confirmar contraseña',
            errorText: state.confirmedPassword.displayError != null ? 'contraseñas diferentes' : null,
          ),
        );
      },
    );
  }
}

class _SignUpButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      builder: (context, state) {
        return state.status.isInProgress
            ? const CircularProgressIndicator()
            : ElevatedButton(
          key: const Key('signUpForm_continue_ElevantedButton'),
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          onPressed: state.isValid
              ? () => context.read<SignUpBloc>().add(SignupSubmitted())
              : null,
          child: const Text('Registrarse'),
        );
      },
    );
  }
}