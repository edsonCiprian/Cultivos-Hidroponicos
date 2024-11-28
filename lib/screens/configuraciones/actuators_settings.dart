import 'package:flutter/material.dart';

class ActuatorsDetails extends StatefulWidget {
  const ActuatorsDetails({Key? key}) : super(key: key);

  @override
  State<ActuatorsDetails> createState() => _ActuatorsDetailsState();
}

class _ActuatorsDetailsState extends State<ActuatorsDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista de actuadores"),
      ),
      body:ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index){
            return Card(
              child: ListTile(
                title: Text("Actuador N° ${index+1}"),
                subtitle: Text("Numero de elementos - 2"),
                trailing: Icon(Icons.sensors),
              ),
            );
          }
      ),
    );
  }
}
