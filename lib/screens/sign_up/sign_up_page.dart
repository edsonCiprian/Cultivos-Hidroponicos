import 'package:authentication_repository/authentication_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/blocs.dart';
import '../../widgets/login/login_exports.dart';
import 'sign_up_form.dart';

class SignUpPage extends StatelessWidget {
  static Route route() =>
      MaterialPageRoute(builder: (_) => const SignUpPage());

  const SignUpPage({Key? key}) : super(key: key);

  static const Color _brandGreen = Color(0xFF2E7D32);
  static const Color _lightGreen = Color(0xFFE8F5E9);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return BlocProvider(
      create: (context) => SignUpBloc(
        repositorioAutenticacion:
            RepositoryProvider.of<AuthenticationRepository>(context),
      ),
      child: Scaffold(
        backgroundColor: _lightGreen,
        appBar: AppBar(
          title: const Text(
            'Registrarse',
            style: TextStyle(color: Colors.black87),
          ),
          backgroundColor: _lightGreen,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black87),
        ),
        body: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: size.height * 0.58,
              child: ClipPath(
                clipper: InvertedParabolaClipper(),
                child: Container(color: _brandGreen),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding:
                        EdgeInsets.fromLTRB(24, 8, 24, 24 + bottomInset),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 8,
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          Image.asset(
                            'assets/logo_app.png',
                            height: 120,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'CREAR CUENTA',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                              letterSpacing: 1.2,
                              color: _brandGreen.withValues(alpha: 0.9),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Card(
                            elevation: 10,
                            shadowColor: Colors.black26,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            color: Colors.white,
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 28,
                              ),
                              child: SignUpForm(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
