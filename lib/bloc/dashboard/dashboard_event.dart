import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';

abstract class DashboardEvent extends Equatable{
  const DashboardEvent();
  @override
  List<Object?> get props => [];
}

class LoadDashboard extends DashboardEvent{
  final String collectionPath;
  final int limit;

  const LoadDashboard({
    required this.collectionPath,
    this.limit = 20,
  });
  @override
  // TODO: implement props
  List<Object?> get props => [collectionPath,limit];
}

// Refresh manual (pull-to-refresh)
class RefreshDashboard extends DashboardEvent {}
// Filtrar plantas por estado
class FilterPlantsByStatus extends DashboardEvent {
  final String? statusFilter; // null = todos, 'Saludable', 'Alerta', etc.

  const FilterPlantsByStatus({this.statusFilter});

  @override
  List<Object?> get props => [statusFilter];
}
// Seleccionar una planta para ver detalle
class SelectPlant extends DashboardEvent {
  final String plantId;
  const SelectPlant({required this.plantId});
  @override
  List<Object?> get props => [plantId];
}

class PlantsUpdated extends DashboardEvent {
  final List<Plantas> plants;
  const PlantsUpdated({required this.plants});
  @override
  List<Object?> get props => [plants];
}

class PlantsLoadFailed extends DashboardEvent {
  final String message;
  const PlantsLoadFailed({required this.message});
  @override
  List<Object?> get props => [message];
}