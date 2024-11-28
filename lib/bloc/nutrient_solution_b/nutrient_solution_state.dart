part of 'nutrient_solution_bloc.dart';

class NutrientSolutionState extends Equatable {

  final FormzSubmissionStatus status;
  final MinValue capacity;
  final GenericCollection? nutrientSolution;
  final bool isValid;

  const NutrientSolutionState({
    this.capacity = const MinValue.pure(),
    this.status = FormzSubmissionStatus.initial,
    this.nutrientSolution,
    this.isValid = false,
});
  NutrientSolutionState copyWith({
    MinValue ? capacity,
    FormzSubmissionStatus ? status,
    GenericCollection? nutrientSolution,
    bool? isValid
  }) {

    return NutrientSolutionState(
      capacity: capacity ?? this.capacity,
      status: status ?? this.status,
      nutrientSolution: nutrientSolution ?? this.nutrientSolution,
      isValid: isValid ?? this.isValid
    );
  }
  @override
  // TODO: implement props
  List<Object?> get props => [capacity, status, nutrientSolution,isValid];
}

