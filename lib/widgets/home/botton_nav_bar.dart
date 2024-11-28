import 'package:flutter/material.dart';

class Navigation_Bar extends StatelessWidget {
  const Navigation_Bar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text('Home Page test'),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        currentIndex: 0,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sensors),
            label: "Sensores",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.report),
            label: "Reporte",
          ),
          /*BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings",
          )*/
        ],
      ),
    );

  }
}
