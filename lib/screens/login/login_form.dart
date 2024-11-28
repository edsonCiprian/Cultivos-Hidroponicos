import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hydro_app/widgets/login/email_input.dart';
import 'package:hydro_app/widgets/login/login_exports.dart';

import '../../bloc/blocs.dart';
import '../sign_up/sign_up.dart';
class LoginForm extends StatelessWidget {
  const LoginForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
        listener: (context, state){
          if(state.status.isFailure){
            ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(content: Text("Error al autenticar Usuario")),
                );
          }
        },
      child: Container(
        color: Colors.white60, // Fondo marrón
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50,),
            Image.asset(

              'assets/logo_oficial.png',
              height: 170,
              color: Colors.green,
              alignment: Alignment.center,
            ),
            // Espacio para el título y las imágenes de los animales

            // Espacio para el globo terráqueo y naturaleza con la parábola invertida
            Expanded(

              child: Center(

                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Positioned(
                      top: 16,
                      child: Text(
                        'INICIAR SESIÓN',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18.0,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    ClipPath(
                      clipper: InvertedParabolaClipper(),
                      child: Container(
                        height: double.infinity,  // Ajusta la altura según lo necesites
                        width: double.infinity,   // Abarcar todo el ancho de la pantalla
                        // color: Color(0xff08e94b),
                        color: Colors.green,
                      ),
                    ),
                    Positioned(
                        top: 50,
                        child: Card(
                          elevation: 15,
                          shadowColor: Colors.black.withOpacity(0.8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          color: Colors.white,
                          child: Container(
                            height: 470,
                            width: 330,
                            child: Column(
                              children: [
                                const SizedBox(height: 20),
                                Container(child: EmailInput(), width: 280, height: 45,),
                                const SizedBox(height: 20),
                                Container(child: PasswordInput(), width: 280, height: 68,),
                                const SizedBox(height: 20,),
                                LoginButton(),
                                const SizedBox(height: 20),
                                GoogleLoginButton(),
                                const SizedBox(height: 20),
                                SignUpButton(),
                              ],
                            ),
                          ),
                        )
                    ),
                    // Texto de bienvenida

                    // Botón de "Empezar"

                  ],
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
