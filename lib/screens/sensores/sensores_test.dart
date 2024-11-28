import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:realtime_repository/realtime_repository.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/loading_indicator.dart';

class SensoresGridView extends StatefulWidget {
  const SensoresGridView({Key? key}) : super(key: key);

  @override
  State<SensoresGridView> createState() => _SensoresGridViewState();
}

class _SensoresGridViewState extends State<SensoresGridView> with SingleTickerProviderStateMixin{
  late TabController controller;
  int _selectedIndex = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = new TabController(length: 2, vsync: this);
    context.read<SensoresStatusBloc>().add(LoadSensoresStatusEvent("hidroponico"));
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
              title:  Text("Sensores status",style: TextStyle(color: Colors.black)),
                backgroundColor: Color(0xffd9eafc),
              //d9eafc
              //eff4f9

              elevation: 0,
              centerTitle: true,
              bottom:   TabBar(
                  isScrollable: true,
                  controller: controller,
                  padding: EdgeInsets.all(5),
                  indicatorWeight: 2.5,
                  indicatorSize: TabBarIndicatorSize.label,

                  indicatorPadding: EdgeInsets.all(5.0),
                  indicatorColor: Colors.blue,
                  labelColor: Colors.black,
                  onTap: (value){
                    if(value == 0){
                      context.read<SensoresStatusBloc>().add(LoadSensoresStatusEvent("hidroponico"));
                    }else if(value ==1){
                      context.read<SensoresStatusBloc>().add(LoadSensoresStatusEvent("germinador"));
                    }
                    /*
                    else if (value ==2){
                      context.read<SensoresStatusBloc>().add(LoadSensoresStatusEvent("plantas"));
                    }
                    else if(value == 3){
                      context.read<SensoresStatusBloc>().add(LoadSensoresStatusEvent("germinador"));
                    }*/
                  },
                  tabs: const <Widget>[
                    Tab( text: "Hidroponico",),
                    Tab( text: "Germinador",),
                    //Tab( text: "Plantas data",),
                    //Tab( text: "Germinador",),


                  ],
              ),
      ),

      body:   BlocBuilder<SensoresStatusBloc, SensoresStatusState>(
        builder: (context, state) {
          if (state is LoadingSensoresStatusState) {
            //To complete, when init the default path was germinator, but not ever.
            //context.read<SensoresStatusBloc>().add(LoadSensoresStatusEvent("germinador"));
            return LoadingIndicator();
          }else if(state is LoadedSensoresStatusState) {
            return Container(
              color: Color(0xffd9eafc),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,

                padding: EdgeInsets.all(10),
                children: _GenerarListadeCards(state.sensoresStatus),

              ),
            );
          }else{
            return Container();
          }
        },
      ),
    );
  }
}

List<Widget> _GenerarListadeCards(SensoresStatus sensoresCollections){
  var sensoresMap = sensoresCollections.toEntity().toDocument() as Map;
  List<Widget> childs=[];
  sensoresMap.forEach((key, value) {
    if(key!= "id" && key!="timeStamp"){
      childs.add(miCard(key.toString(),value.toString() ));
    }
  });
  return childs;
}
Card miCard(String valor, String name,) {

  String newValueToShow = _GenerarValorAMostrar(name, valor);
  String pathIcono = GenerarIcono(valor);
  return Card(
    shape: RoundedRectangleBorder(
      side: BorderSide(color: Colors.white70, width: 12),
      borderRadius: BorderRadius.circular(35),

    ),
    color: Colors.white,
    margin: EdgeInsets.all(15),
    elevation: 20 ,

    child:  SizedBox(
      width: 120,
      height: 120,
      child: Column(

        children: <Widget>[

          Container(

              height: 40,
              width: 40,
              margin: EdgeInsets.all(15),
              alignment: Alignment.bottomLeft,
              //alignment: Alignment.topLeft,
              //child: iconoDeSensor
              child: Image.asset(pathIcono),
          ),
          Container(
              margin: EdgeInsets.only(left: 30),
              alignment: Alignment.centerLeft,
              child: Text(valor, style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          color: Colors.black
              ))),
          Container(
            margin: EdgeInsets.only(left: 30),
            alignment: Alignment.centerLeft,
            child: Switch(
              value: name == 'true' ,
              activeColor: Colors.green,
              inactiveTrackColor: Colors.red,

              onChanged:(_)=>{},

            ),
          ),
        ],
      ),
    ),
  );
}


String _GenerarValorAMostrar(String etiqueta, String valor){
  switch (etiqueta){
    case "temperatura":
      {
        return valor +" °C";
      }break;
    case "humedad":{
      return valor + " %";
    }break;
    case "luz":{
      return valor + " lux";
    }break;
    case "tempMedio":{
      return valor + " °C";
    }break;
    default :{
      return valor;
    }break;
  }
}
String GenerarIcono(String etiqueta){
  Icon icono;
  double _size = 40;
  switch (etiqueta){
    case "cePlantas":
      {
        return "assets/speed.png";
      }break;
    case "ceTanque":{
      return  "assets/ce-meter.png";
    }break;
    case "humedadMedio":{
      return "assets/humidity-1.png";
    }break;
    case "luzMedio":{
      return "assets/brightness.png";
    }break;
    case "odPlantas":{
      return "assets/oxygen-saturation.png";
    }break;
    case "phPlantas":{
      return "assets/ph-meter.png";
    }break;
    case "phTanque":{
      return "assets/ph.png";
    }break;
    case "ds18b":{
      return "assets/humidity-sensor.png";
    }break;
    case "luz":{
        return "assets/brightness.png";
    }break;
    case "temperatura":{
        return "assets/warm.png";
    }break;
    default :{
      return "assets/metering.png";
    }break;
  }
}