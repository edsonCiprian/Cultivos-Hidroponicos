import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:hydro_app/widgets/login/login_exports.dart';

import '../../bloc/blocs.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  static const Color _brandGreen = Color(0xFF2E7D32);
  static const Color _lightGreen = Color(0xFFE8F5E9);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state.status.isFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text('Error al autenticar Usuario')),
            );
        }
      },
      child: Container(
        color: _lightGreen,
        child: Stack(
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
                    padding: EdgeInsets.fromLTRB(24, 24, 24, 24 + bottomInset),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 24,
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 12),
                          Image.asset(
                            'assets/logo_app.png',
                            height: 120,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 28),
                          Text(
                            'INICIAR SESIÓN',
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
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 28,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const EmailInput(),
                                  const SizedBox(height: 16),
                                  const PasswordInput(),
                                  const SizedBox(height: 24),
                                  const LoginButton(),
                                  const SizedBox(height: 14),
                                  const GoogleLoginButton(),
                                  const SizedBox(height: 8),
                                  const SignUpButton(),
                                ],
                              ),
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
