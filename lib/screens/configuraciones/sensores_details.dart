import 'package:flutter/material.dart';

class SensoresDetails extends StatefulWidget {
  const SensoresDetails({Key? key}) : super(key: key);

  @override
  State<SensoresDetails> createState() => _SensoresDetailsState();
}

class _SensoresDetailsState extends State<SensoresDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detalles de Sensores"),
      ),
      body: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index){
            return Card(
              child: ListTile(
                title: Text("Sensor de PH ${index}"),
                subtitle: Text("Numero de elementos - 2"),
                trailing: Icon(Icons.sensors),
              ),
            );
          }
      ),
    );
  }
}
