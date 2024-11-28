part of 'nutrient_solution_bloc.dart';

abstract class NutrientSolutionEvent extends Equatable {
  const NutrientSolutionEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CapacityValueChanged extends NutrientSolutionEvent{
  final String capacityValue;
  final String residualSolution;
  final String path;
  const CapacityValueChanged(this.capacityValue, this.residualSolution, this.path);
  @override
  // TODO: implement props
  List<Object?> get props => [capacityValue, residualSolution, path];
}

class NutrientSolutionDocumentLoaded extends NutrientSolutionEvent{
  final GenericCollection collection;
  const NutrientSolutionDocumentLoaded(this.collection);
  @override
  // TODO: implement props
  List<Object?> get props => [collection];
}

class SaveNutSolutionSubmitted extends NutrientSolutionEvent{
  final String dataPath;
  const SaveNutSolutionSubmitted(this.dataPath);

  @override
  // TODO: implement props
  List<Object?> get props => [dataPath];
}