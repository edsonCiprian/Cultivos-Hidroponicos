// Define un CustomClipper para la parábola invertida más abierta
import 'package:flutter/rendering.dart';

class InvertedParabolaClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    // Comenzar desde la esquina superior izquierda
    path.lineTo(0, size.height/2.3);  // Ajusta la altura de inicio

    // Dibujar una parábola invertida desde la mitad hacia el borde inferior
    path.quadraticBezierTo(
      size.width / 2, // Punto de control en el centro horizontal
      180, // Punto más bajo de la parábola invertida (ajustado más arriba para ser más abierto)
      size.width, // Final de la parábola en el borde derecho
      size.height/2.3 , // Misma altura que el inicio en el borde derecho
    );

    // Cerrar el camino
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}