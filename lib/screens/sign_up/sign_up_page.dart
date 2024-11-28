import 'package:authentication_repository/authentication_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/blocs.dart';
import '../../widgets/login/login_exports.dart';
import 'sign_up_form.dart';

class SignUpPage extends StatelessWidget {

  //Ruta
  static Route route()=> MaterialPageRoute(builder: (_) => const SignUpPage());

  //Constructor
  const SignUpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrarse'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: BlocProvider(
          create: (context){
            return SignUpBloc(
              repositorioAutenticacion:
              RepositoryProvider.of<AuthenticationRepository>(context),

            );

          },
          child: Scaffold(
            body: Container(
              color: Colors.white, // Fondo marrón
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    height: 170,
                    'assets/logo_oficial.png',
                    color: Colors.green,
                  ),
                  Expanded(

                    child: Center(

                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ClipPath(
                            clipper: InvertedParabolaClipper(),
                            child: Container(
                              height: double.infinity,  // Ajusta la altura según lo necesites
                              width: double.infinity,   // Abarcar todo el ancho de la pantalla
                              color: Colors.green,
                            ),
                          ),
                          Positioned(
                              top: 50,
                              child: Card(
                                elevation: 15,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                color: Colors.white,
                                child: Container(
                                  height: 470,
                                  width: 330,
                                  child: Column(
                                    children: [
                                      SignUpForm(),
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
          ),
        ),
        // child: ,
      ),
    );
  }
}
