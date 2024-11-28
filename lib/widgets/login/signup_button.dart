import 'package:flutter/material.dart';

import '../../screens/sign_up/sign_up_page.dart';




class SignUpButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextButton(
      
      onPressed: () => Navigator.of(context).push<void>(SignUpPage.route()),
      style: TextButton.styleFrom(
        minimumSize: Size(260, 10),
        // primary: Colors.blue, // Color azul similar al de la imagen
        padding: EdgeInsets.symmetric(horizontal: 70, vertical: 10),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.blue, width: 2), // Bordes azules
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      child: const Text('Crear cuenta'),
    );
  }
}
