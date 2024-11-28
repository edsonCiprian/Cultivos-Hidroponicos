import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/login/login_bloc.dart';

class PasswordInput extends StatefulWidget {
  @override
  PasswordInputState createState() => PasswordInputState();
}

class PasswordInputState extends State<PasswordInput> {
  bool _passwordVisible = false; // Indica si la contraseña es visible o no

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      buildWhen: (previous, current) => previous.password != current.password,
      builder: (context, state) {
        return TextField(

          key: const Key('loginForm_passwordInput_textField'),
          onChanged: (password) =>
              context.read<LoginBloc>().add(LoginPasswordChanged(password)),
          keyboardType: TextInputType.text,
          obscureText: !_passwordVisible, // Si _passwordVisible es true, entonces obscureText es false y viceversa
          decoration: InputDecoration(
            labelText: 'Password',
            helperText: '8 caracteres como mínimo',
            prefixIcon: const Padding(
              padding: EdgeInsetsDirectional.only(start: 0),
              child: Icon(Icons.lock_outlined,color: Colors.orangeAccent,),
            ),
            suffixIcon: Padding(
              padding: EdgeInsetsDirectional.only(end: 12.0),
              child: IconButton(
                icon: Icon(
                  _passwordVisible
                      ? Icons.visibility
                      : Icons.visibility_off, // Cambiamos el ícono basado en _passwordVisible
                ),
                onPressed: () {
                  setState(() {
                    _passwordVisible = !_passwordVisible; // Cambia el estado de _passwordVisible cuando se presiona el ícono
                  });
                },
              ),
            ),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.blue),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.red),
            ),
            errorText: state.password.displayError != null
                ? 'Contraseña inválida'
                : null,
          ),
        );
      },
    );
  }
}

