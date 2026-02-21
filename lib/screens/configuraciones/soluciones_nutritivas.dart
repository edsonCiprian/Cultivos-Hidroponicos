import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:realtime_repository/realtime_repository.dart';

import '../../bloc/blocs.dart';
import '../../widgets/reportes/loading_indicator.dart';

class NutrientSolutionScreen extends StatefulWidget {
  const NutrientSolutionScreen({Key? key}) : super(key: key);

  @override
  State<NutrientSolutionScreen> createState() => _NutrientSolutionScreenState();
}

class _NutrientSolutionScreenState extends State<NutrientSolutionScreen> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<CrudFirestoreBloc>().add(const ReadFirestoreCollectionSnapshot("SolucionNutritiva",1));
    super.initState();
  }
  @override
  void dispose() {
    // TODO: implement dispose

    super.dispose();
  }
  @override
  Widget build(BuildContext ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Soluciones Nutritivas"),
      ),
      body: BlocBuilder<CrudFirestoreBloc, CrudFirestoreState>(

                builder: (context, state) {
                  if(state is LoadingCrudFirestoreState){
                    return LoadingIndicator();
                  }else if(state is LoadedCrudFirestoreCollectionState) {
                    context.read<NutrientSolutionBloc>().add(NutrientSolutionDocumentLoaded(state.crudCollection[0]));
                    List keys = state.crudCollection[0].toEntity().toDocument().keys.toList();
                    List values = state.crudCollection[0].toEntity().toDocument().values.toList();
                    return ListView.builder(
                    itemCount: 5,
                    itemBuilder: (_, index) {
                      if(keys[index+1]!= "id" && keys[index +1 ]!="timeStamp") {
                        var aux = values[index + 1] as NutrientSolutionCapacity;
                          return Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [

                              _NutrientSolutionCard(
                                  capacity: aux.capacidad.toString(),
                                  residualSolution: aux.solucionRestante.toString(),
                                  tagName: keys[index + 1],
                                  nsCollection: state.crudCollection[0] as NutrientSolutionCollection,
                              ).build(context),
                              _NutrientSolutionPercentage(capacity: aux.capacidad!,residualSolution: aux.solucionRestante!,),
                            ],),
                        );
                      }
                      else{
                        return Container();
                      }
                    },

                    );
                  }
                  else{
                    return Container();
                  }
          },
        ),
    );
  }

}

class _NutrientSolutionCard extends StatelessWidget {
  final String capacity;
  final String tagName;
  final String residualSolution;
  final NutrientSolutionCollection nsCollection;
  const _NutrientSolutionCard({
    Key? key,
    required this.capacity,
    required this.tagName,
    required this.residualSolution,
    required this.nsCollection,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //Generate new NutrientSolutionCapacity class
    NutrientSolutionCapacity nsAux = NutrientSolutionCapacity(capacidad: double.parse(capacity), solucionRestante: double.parse(capacity));
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: Container(
        color: Colors.white,
        width: 200, height: 200,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ListTile(
                title: Text(residualSolution,style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), ),
                subtitle: const Text("litros", style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
                //leading: Icon(Icons.water_drop, color: Colors.blue),
                trailing: IconButton(
                  icon: const Icon(Icons.restart_alt_outlined, color: Colors.blue,),
                  onPressed: ()async{
                    switch(tagName){
                      case "acidoCitrico":  {context.read<CrudFirestoreBloc>().add(CreateFirestoreCollection("SolucionNutritiva", nsCollection.copyWith(acidoCitrico: nsAux)));}break;
                      case "acidoFosforico":{context.read<CrudFirestoreBloc>().add(CreateFirestoreCollection("SolucionNutritiva", nsCollection.copyWith(acidoFosforico: nsAux)));}break;
                      case "solucionA":     {context.read<CrudFirestoreBloc>().add(CreateFirestoreCollection("SolucionNutritiva", nsCollection.copyWith(solucionA: nsAux)));}break;
                      case "solucionB":     {context.read<CrudFirestoreBloc>().add(CreateFirestoreCollection("SolucionNutritiva", nsCollection.copyWith(solucionB: nsAux)));}break;
                      case "solucionC":     {context.read<CrudFirestoreBloc>().add(CreateFirestoreCollection("SolucionNutritiva", nsCollection.copyWith(solucionC: nsAux)));}break;
                    }
                  },),
              ),
              Text("    $tagName",style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400),),
              ListTile(
                title: Text(capacity,style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                subtitle: const Text("Capacidad Litros", style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
                trailing: IconButton(
                    icon: const Icon(Icons.edit, color: Colors.green,),
                    onPressed: (){
                      opeDialog(capacity, tagName, residualSolution, 1, context);
                    },

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Future<void> opeDialog(String capacity, String tagName, String residualSolution, int item, BuildContext context1) {
    return showDialog<void>(
      context: context1,
      barrierDismissible: false,

      builder: (_) {
        var width = MediaQuery.of(_).size.width;
        return BlocProvider.value(
          value:context1.read<NutrientSolutionBloc>(),
          child: AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(tagName,textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold),),
                    IconButton(
                      onPressed: (){Navigator.of(_, rootNavigator: true).pop();},
                      icon: const Icon(Icons.cancel,),
                      color: Colors.grey[300],
                      iconSize: 31,
                    ),

                  ],
                ),

                content: Container(
                  color: Colors.white,
                  height: 180,
                  width: width +50,
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding:  const EdgeInsets.all(15.0),
                    child: Column(

                      //mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Capacidad "),
                        const SizedBox(height: 10,),
                        _CapacityValueForm(valueToShow: capacity, residualSolution: residualSolution, pathName: tagName),
                        /*const SizedBox(height: 15,),
                        Text("Solucion restante "),
                        const SizedBox(height: 10,),
                        ResidualNSValueForm(valueToShow: residualSolution, name: tagName)*/

                        // TextButton(onPressed: (){}, child: Text("Guardar"))
                      ],
                    ),
                  ),
                ),
                actions: [

                  _SaveButton(itemName: tagName),
                ],
                ),
      );
      },
    );
  }
}

class _NutrientSolutionPercentage extends StatelessWidget {
  final double capacity;
  final double residualSolution;

  const _NutrientSolutionPercentage({
    Key? key,
    required this.capacity,
    required this.residualSolution,

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // var aux = (residual_solution/capacity)*100;

    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: Container(
        height: 180,
        width: 75,
        alignment: Alignment.center,
        color: Colors.white,
        //color: Colors.greenAccent,
        child:  ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: Container(
            height: 160,
            width: 55,
            color: Colors.white,
            child: Stack(
              fit: StackFit.expand,
              children: [RotatedBox(
                quarterTurns: -1,
                child: LinearProgressIndicator(
                  value: (residualSolution/capacity),
                  color: _showColor((residualSolution/capacity)*100),
                  backgroundColor: Colors.white,
                  semanticsLabel: "0.4",
                ),
              ),
                Center(child:Text("${(((residualSolution/capacity)*100).round()).toString()} %", textAlign: TextAlign.left,)),
            ]
            ),
          ),
        ),
      ),
    );
  }
  Color _showColor(double percentaje){
    if(percentaje>=50){
      return Colors.lightBlue.shade100;
    }
    else if(percentaje>30){
      return Colors.orange;
    }
    else if(percentaje>20){
      return Colors.red.shade300;
    }
    else{
      return Colors.red;
    }
  }
}

class _CapacityValueForm extends StatelessWidget {
  final String valueToShow;
  final String residualSolution;
  final String pathName;
  const _CapacityValueForm({
    Key? key,
    required this.valueToShow,
    required this.residualSolution,
    required this.pathName
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<NutrientSolutionBloc, NutrientSolutionState>(
      //bloc: NutrientSolutionBloc(),
      listener: (context, state){
        if(state.status.isFailure){
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text("Error al registrar información")),
            );
        }
      },
      child: BlocBuilder<NutrientSolutionBloc, NutrientSolutionState>(
        //bloc: NutrientSolutionBloc(),
        builder: (context,  state) {
          print("sdkasjdklasdjkals");
          print(state.nutrientSolution.toString());
          return TextField(
            maxLines: 1,
            //controller: minValue,
            readOnly: false,
            textAlign: TextAlign.left,
            textAlignVertical: TextAlignVertical.center,
            decoration:  InputDecoration(
              filled: true,
              fillColor: const Color(0xffe4f5eb),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.0),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.0),
                borderSide: BorderSide.none,
              ),

              hintText: "Nuevo valor",
              labelText: valueToShow,
              prefixText: ' ',
              //prefixIcon: const Icon(FontAwesomeIcons.circleMinus,size: 20,),
              errorText: state.isValid? 'datos incorrectos': null,
            ),
            onChanged: (minValue) {
              context.read<NutrientSolutionBloc>().add(CapacityValueChanged(minValue, residualSolution, pathName));

            },
            keyboardType: TextInputType.number,


          );
        },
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
    return BlocBuilder<NutrientSolutionBloc, NutrientSolutionState>(
      //bloc: NutrientSolutionBloc(),
      buildWhen: (previous, current)=>previous.status != current.status,
      builder: (_, state) {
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
              context.read<NutrientSolutionBloc>().add(await SaveNutSolutionSubmitted("SolucionNutritiva"));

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
