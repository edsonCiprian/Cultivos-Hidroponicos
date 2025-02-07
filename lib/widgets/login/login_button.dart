import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import '../../bloc/login/login_bloc.dart';

class LoginButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc,LoginState>(
      builder: (context, state) {
        return state.status.isInProgress
            ? const CircularProgressIndicator()
            : ElevatedButton(

          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            // disabledBackgroundColor: Colors.blue,
            // disabledBackgroundColor: Color(0xff60412B),
            disabledBackgroundColor: Colors.grey,
            minimumSize: Size(265, 10),
            padding: EdgeInsets.symmetric(horizontal: 60, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: state.isValid
              ? () => context.read<LoginBloc>().add(const LoginSubmitted())
              : null,
          child: const Text('Iniciar Sesiónnnn', style: TextStyle(color: Colors.white, fontWeight:  FontWeight.bold),),
        );
      },
    );
  }
}