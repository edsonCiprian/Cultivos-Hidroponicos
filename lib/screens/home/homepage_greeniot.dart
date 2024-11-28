import 'package:flutter/material.dart';

class GreenIotHomePage extends StatefulWidget {
  const GreenIotHomePage({Key? key}) : super(key: key);

  @override
  State<GreenIotHomePage> createState() => _GreenIotHomePageState();
}

class _GreenIotHomePageState extends State<GreenIotHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 150,
            color: Colors.black,
            child: Image.asset("assets/logo.png", height: 120),
          ),
          Expanded(
            child: GridView.count(
              padding: EdgeInsets.all(20),

              crossAxisCount:2 ,
              children: [
                //Image.asset("assets/logo.png", height: 120),
                HomeCard("Sensores", Icons.sensors),
                HomeCard("Actuadores", Icons.workspace_premium),
                HomeCard("Reportes", Icons.bar_chart),
                HomeCard("Soluciones Nutritivas", Icons.water_drop_outlined,),
                HomeCard("Configuraciones", Icons.settings),
                HomeCard("Sensar Datos", Icons.sensors),


              ],
            ),
          ),
        ],
      ),
    );
  }
}
Card HomeCard(String title, IconData icono){
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.black,width: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      margin: EdgeInsets.all(5),
      elevation: 2,
      child: Container(
        padding: EdgeInsets.all(15),
          width: 50,
          height: 50,
          child: Column(
            children: [
              Icon(icono, size: 50,),
              Text(title),
            ],
          ),

      ),

    );
}
