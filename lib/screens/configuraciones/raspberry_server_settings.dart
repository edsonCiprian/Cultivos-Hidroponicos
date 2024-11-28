import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class RaspberryAndArduino extends StatefulWidget {
  const RaspberryAndArduino({Key? key}) : super(key: key);

  @override
  State<RaspberryAndArduino> createState() => _RaspberryAndArduinoState();
}

class _RaspberryAndArduinoState extends State<RaspberryAndArduino> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Estado del Servidor"),),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 15,top: 15),
        child: ListView(
          children: [
            ListTile(
              title: Row(
                children: [
                  Icon(FontAwesomeIcons.raspberryPi, color: Color(0xffc51d34),),
                  Text("    Raspberry"),
                ],
              ),
              subtitle: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("Estado"),
                  Switch(value: true, onChanged: (_)=>{}),

                ],
              ),
              trailing: Container(
                height: 50,
                child: Column(
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.restart_alt_outlined)),
                    IconButton(onPressed: (){}, icon: Icon(FontAwesomeIcons.powerOff))
                  ],
                ),
              ),
              // trailing: IconButton(onPressed: (){}, icon: Icon(FontAwesomeIcons.powerOff)),
            ),
            ListTile(
              title: Row(
                children: [
                  Icon(FontAwesomeIcons.microchip, color: Color(0xff008f94),),
                  Text("  Arduino - Germinador"),
                ],
              ),
              subtitle: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("Estado"),
                  Switch(value: true, onChanged: (_)=>{}),

                ],
              ),
              trailing: Container(
                height: 50,
                child: Column(
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.restart_alt)),
                    IconButton(onPressed: (){}, icon: Icon(FontAwesomeIcons.powerOff))
                  ],
                ),
              ),
              // trailing: IconButton(onPressed: (){}, icon: Icon(FontAwesomeIcons.powerOff)),
            ),
            ListTile(
              visualDensity: VisualDensity(vertical: 3),
              title: Row(
                children: [
                  Icon(FontAwesomeIcons.microchip, color: Color(0xff008f94),),
                  Text("  Arduino - Core"),
                ],
              ),
              subtitle: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("Estado"),
                  Switch(value: true, onChanged: (_)=>{}),

                ],
              ),
              trailing: Container(
                height: 50,
                child: Column(
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.restart_alt)),
                    IconButton(onPressed: (){}, icon: Icon(FontAwesomeIcons.powerOff))
                  ],
                ),
              ),
              // trailing: IconButton(onPressed: (){}, icon: Icon(FontAwesomeIcons.powerOff)),
            ),
          ],
        ),
      ),
    );
  }
}
