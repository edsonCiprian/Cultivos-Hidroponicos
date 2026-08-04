import 'package:flutter/material.dart';

import '../../screens/sign_up/sign_up_page.dart';

class SignUpButton extends StatelessWidget {
  const SignUpButton({super.key});

  static const Color _brandGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.of(context).push<void>(SignUpPage.route()),
      style: TextButton.styleFrom(
        foregroundColor: _brandGreen,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      child: const Text.rich(
        TextSpan(
          text: '¿No tienes cuenta? ',
          style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w400),
          children: [
            TextSpan(
              text: 'Crear cuenta',
              style: TextStyle(
                color: _brandGreen,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
