import 'package:flutter/material.dart';

class Sensores_Screen extends StatelessWidget {
  const Sensores_Screen({Key? key}) : super(key: key);
  static Page page() => const MaterialPage<void>(child: Sensores_Screen());
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        child: Text("Sensores test"),
      ),
    );
  }
}



class Reportes_Screen extends StatelessWidget {
  const Reportes_Screen({Key? key}) : super(key: key);
  static Page page() => const MaterialPage<void>(child: Reportes_Screen());
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        child: Text("Reportes  test home page 2.0."),
      ),
    );
  }
}
