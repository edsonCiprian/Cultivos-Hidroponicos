import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';
import 'package:realtime_repository/realtime_repository.dart';

import '../crud_firestore/crud_firestore_bloc.dart';

part 'nutrient_solution_event.dart';
part 'nutrient_solution_state.dart';


class NutrientSolutionBloc extends Bloc<NutrientSolutionEvent, NutrientSolutionState> {
  NutrientSolutionBloc() : super(NutrientSolutionState()) {

    on<CapacityValueChanged>(_onCapacityValueChanged);
    on<NutrientSolutionDocumentLoaded>(_onNutrientSolutionDocumentLoaded);
    on<SaveNutSolutionSubmitted>(_onSaveNutSolutionSubmitted);

  }

  FutureOr<void> _onCapacityValueChanged(CapacityValueChanged event, Emitter<NutrientSolutionState> emit) async{

    final capacityValueInput = MinValue.dirty(event.capacityValue);
    emit(
      state.copyWith(
        capacity: capacityValueInput,
        isValid: Formz.validate([state.capacity]),
      )
    );
    print("Impresion de la collection");
    print(state.nutrientSolution.toString());
    NutrientSolutionCollection aux = state.nutrientSolution as NutrientSolutionCollection;
    /* CAMBIOS EN LA VARIABLE
    NutrientSolutionCapacity changes = NutrientSolutionCapacity(
        capacidad: double.parse(state.capacity.value),
        solucionRestante: double.parse(event.residualSolution),
    );*/
    double changes = double.parse(state.capacity.value);
    emit(await state.copyWith(nutrientSolution: await _updateValues(event.path, aux, changes)));

  }

  FutureOr<void> _onNutrientSolutionDocumentLoaded(NutrientSolutionDocumentLoaded event, Emitter<NutrientSolutionState> emit) {
    emit(state.copyWith(nutrientSolution: event.collection));
  }



  FutureOr<void> _onSaveNutSolutionSubmitted(SaveNutSolutionSubmitted event, Emitter<NutrientSolutionState> emit) async{
    if(state.isValid){
      emit(state.copyWith(status: FormzSubmissionStatus.inProgress));
      CrudFirestoreBloc aux = CrudFirestoreBloc(sensoresRepository: RtdbSensoresRepository());
      aux.add(await CreateFirestoreCollection(event.dataPath, state.nutrientSolution!));
    emit(state.copyWith(status: FormzSubmissionStatus.success));
    }
  }
}
NutrientSolutionCollection _updateValues(String itemName, NutrientSolutionCollection nutrientSolutionCollection, double values){

  switch(itemName){
    case "acidoCitrico":
      {return nutrientSolutionCollection.copyWith(acidoCitrico: nutrientSolutionCollection.acidoCitrico,);}break;
    case "acidoFosforico":
      {return nutrientSolutionCollection.copyWith(acidoFosforico: nutrientSolutionCollection.acidoFosforico);}break;
    case "solucionA":
      {return nutrientSolutionCollection.copyWith(solucionA: nutrientSolutionCollection.solucionA);}break;
    case "solucionB":
      {return nutrientSolutionCollection.copyWith(solucionB: nutrientSolutionCollection.solucionB);}break;
    case "solucionC":
      {return nutrientSolutionCollection.copyWith(solucionC: nutrientSolutionCollection.solucionC);}break;

    default: {return nutrientSolutionCollection;}break;
  }

}