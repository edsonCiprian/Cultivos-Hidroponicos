import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/loading_indicator.dart';
import '../../widgets/sensores/iconos.dart';

class SensoresRange extends StatefulWidget {
  const SensoresRange({Key? key}) : super(key: key);

  @override
  State<SensoresRange> createState() => _SensoresRangeState();
}

  class _SensoresRangeState extends State<SensoresRange> {

    final List<String> _itemNameController = [];
    List<bool> _value = [];

    @override
    void initState() {

      // TODO: implement initState
      for(int i = 0; i<6;i++){
        _value.add(false);
        _itemNameController.add("0");
      }
      context.read<CrudFirestoreBloc>().add(const ReadFirestoreCollectionSnapshot("ConfiguracionSistema",1));
      super.initState();
    }

    @override
    void dispose() {
      // TODO: implement dispose
      _itemNameController.clear();

      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: const Text("Rango de Sensores", style: TextStyle(color: Colors.black)), backgroundColor: Color(0xffd9eafc),elevation: 0,),
        backgroundColor: Color(0xffd9eafc),
        body: ListView(
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Card(
              elevation: 1,
              child: ListTile(
                title: Text("Modo de trabajo"),
                subtitle: Text("Manual/Automatico"),
                leading: Icon(Icons.radio_button_checked),
              ),
            ),
            BlocBuilder<CrudFirestoreBloc,CrudFirestoreState>(

                builder: (context, state){
                  if(state is LoadingCrudFirestoreState){
                    return LoadingIndicator();
                  }else if(state is LoadedCrudFirestoreCollectionState) {
                    context.read<SensorRangeSettingsBloc>().add(SensorRangeDocumentLoaded(state.crudCollection[0]));

                    return BlocBuilder<SensorRangeSettingsBloc, SensorRangeSettingsState>(
                      buildWhen: (previous, current)=> previous.sensorRange != current.sensorRange,
                      builder: (context, state) {
                        return state.sensorRange == null
                            ? const CircularProgressIndicator()
                            : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 6,
                          itemBuilder: (context, index) {
                            List keys = state.sensorRange!.toEntity().toDocument().keys.toList();
                            List values = state.sensorRange!.toEntity().toDocument().values.toList();

                            return _generarListadeRango(
                                keys[index + 1], values, context, index);
                          },
                        );

                      },
                    );
                  }else{
                    return Container();
                  }
                }
            ),
          ],
        ),

      );
    }


  Widget _generarListadeRango(String key, List<dynamic> range, BuildContext context, int item){

    if(key!= "id" && key!="timeStamp") {
      var aux = range[item+1] as SensorSettingRange;
      _itemNameController[item] = (key.toString());

      return (_sensorRangeCard(key.toString(), aux.valorMinimo.toString(),
          aux.valorMaximo.toString(), context, item));
    }
    else{
      return Container();
    }

  }


  Widget _sensorRangeCard(String name,String minvalueController, String maxvalueController, BuildContext context, int item){
    String iconoPath = GenerarIconoSensores(name);
    return Padding(
      padding: const EdgeInsets.only(top: 8, left: 15, right: 15),
      child: Container(
        height: 110,
        //width: 120,
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.white70, width: 12),
            borderRadius: BorderRadius.circular(15),

          ),
          child: Column(

            children: [
              const SizedBox(height: 10,),
              Text(name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
              const   SizedBox(height: 5,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(iconoPath, height: 40, width: 40, ),
                  const Icon(FontAwesomeIcons.circleMinus, color: Colors.blue,  size: 15,),
                  _sensorRangeValueBox(minvalueController, item ),
                  // const Text("max:", textAlign: TextAlign.left),
                  const Icon(Icons.add_circle, color: Colors.blue, size: 25),
                  _sensorRangeValueBox(maxvalueController, item ),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: (){
                      opeDialog(name, minvalueController, maxvalueController, item, context);
                    },
                  ),
                ],
              ),
            ],
          ),

        ),
      ),
    );
  }
  _updateIntoFirestoreCollection(){

  }
  Future opeDialog(String name, String minValue, String maxValue, int item, BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,

      builder: (context) {
        var width = MediaQuery.of(context).size.width;
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name,textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold),),
              IconButton(
                onPressed: (){Navigator.of(context, rootNavigator: true).pop();},
                icon: Icon(Icons.cancel,),
                color: Colors.grey[300],
                iconSize: 31,
              ),

            ],
          ),

          content: Container(
            color: Colors.white,
            height: 230,
            width: width +50,
            alignment: Alignment.centerLeft,
            child: Padding(
              padding:  EdgeInsets.all(15.0),
              child: Column(

                //mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("V. Mínimo "),
                  const SizedBox(height: 10,),
                  MinValueForm(valueToShow: minValue),
                  const SizedBox(height: 15,),
                  const Text("V. Máximo "),
                  const SizedBox(height: 10,),
                  MaxValueForm(valueToShow: maxValue, name:name),

                  //TextButton(onPressed: (){}, child: Text("Guardar"))
                ],
              ),
            ),
          ),
          actions: [

            _SaveButton(itemName: name,),

          ],
        );
      },
    );
  }
  Widget _sensorRangeValueBox(String controlador, int item){

    return SizedBox(
      width: 70,
      height: 30,

      child: TextField(

        controller: TextEditingController()..text=controlador,
        /*decoration: const InputDecoration(
          //alignLabelWithHint: true,
          //border: OutlineInputBorder(),
        ),*/
        readOnly: true,
        textAlign: TextAlign.left,
        textAlignVertical: TextAlignVertical.center,
      ),
    );
  }

}

class _SaveButton extends StatelessWidget {
  final String itemName;


  const _SaveButton({
    Key? key,
    required this.itemName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorRangeSettingsBloc, SensorRangeSettingsState>(
      buildWhen: (previous, current)=>previous.status != current.status,
      builder: (context, state) {
        return state.status.isInProgress
            ? const CircularProgressIndicator()
            :Ink(
          decoration: const ShapeDecoration(
            shape: CircleBorder(),
            color: Colors.blue,
          ),
          child: IconButton(
            onPressed: state.isValid?()
            async {
              context.read<SensorRangeSettingsBloc>().add(await SaveRangeSubmitted(itemName));
              //context.read<CrudFirestoreBloc>().add(await UpdateFirestoreDocument("RangoSensores", state.sensorRange!));
              Navigator.of(context, rootNavigator: true).pop();
            }:null,
            icon: Icon(Icons.save,),
            color: Colors.white,
          ),
        );
      },
    );
  }
}

class MinValueForm extends StatelessWidget {
  final String valueToShow;

  const MinValueForm({
    Key? key,
    required this.valueToShow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorRangeSettingsBloc, SensorRangeSettingsState>(
      builder: (context, state) {

        return TextField(
          maxLines: 1,
          //controller: minValue,
          readOnly: false,
          textAlign: TextAlign.left,
          textAlignVertical: TextAlignVertical.center,
          decoration:  InputDecoration(
            filled: true,
            fillColor: Color(0xffe4f5eb),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0),
              borderSide: BorderSide.none,
            ),

            hintText: "Nuevo valor Min",
            labelText: valueToShow,
            prefixText: ' ',
            prefixIcon: const Icon(FontAwesomeIcons.circleMinus,size: 20,),
            errorText: state.minValue.isNotValid? 'datos incorrectos': null,
          ),
          onChanged: (minValue) {
            context.read<SensorRangeSettingsBloc>().add(MinValueChanged(minValue));
          },
          keyboardType: TextInputType.number,


        );
      },
    );
  }
}
class MaxValueForm extends StatelessWidget {
  final String name;
  final String valueToShow;
  const MaxValueForm({
    Key? key,
    required this.valueToShow,
    required this.name
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorRangeSettingsBloc, SensorRangeSettingsState>(
      builder: (context, state) {
        return TextField(
          maxLines: 1,
          //controller: minValue,
          readOnly: false,
          textAlign: TextAlign.left,
          textAlignVertical: TextAlignVertical.center,
          decoration:  InputDecoration(
            filled: true,
            fillColor: Color(0xffe4f5eb),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0),
              borderSide: BorderSide.none,
            ),

            hintText: "Nuevo valor Max.",
            labelText: valueToShow,
            prefixText: ' ',
            prefixIcon: const Icon(Icons.add_circle,),
            errorText: state.maxValue.isNotValid? 'datos incorrectos': null,
          ),
          onSubmitted: (minValue) {
            context.read<SensorRangeSettingsBloc>().add(MaxValueChanged(minValue, name));
          },
          keyboardType: TextInputType.number,


        );
      },
    );
  }
}
