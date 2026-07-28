import 'package:equatable/equatable.dart';
import 'package:realtime_repository/src/models/sensores/plantas.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();
  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final List<Plantas> plants;
  final List<Plantas> filteredPlants;
  final DateTime lastUpdate;

  const DashboardLoaded({
    required this.plants,
    required this.filteredPlants,
    required this.lastUpdate,
  });
  //Metricas resumidas para las cards del dashboard
  DashboardMetrics get metrics => DashboardMetrics.calculate(plants);
  @override
  List<Object?> get props => [plants, filteredPlants, lastUpdate];
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError({required this.message});
  @override
  List<Object?> get props => [message];
}

//metricas calculadas para el resumen del bashboard
class DashboardMetrics {
  final double avgPH;
  final double avgTemperature;
  final double avgConductivity;
  final double avgOxygen;
  final int healthyCount;
  final int alertCount;

  const DashboardMetrics({
    required this.avgPH,
    required this.avgTemperature,
    required this.avgConductivity,
    required this.avgOxygen,
    required this.healthyCount,
    required this.alertCount,
  });

  factory DashboardMetrics.calculate(List<Plantas> plants) {
    if(plants.isEmpty){
      return const DashboardMetrics(
        avgPH: 0, avgTemperature: 0, avgConductivity: 0, avgOxygen: 0, healthyCount: 0, alertCount: 0
      );
    }
    //final phValues = plants.map((p) => p.potencialHidrogeno ?? 0.0).toList();
    final phValues = plants
        .where((p) => p.potencialHidrogeno != null && p.potencialHidrogeno! > 4)
        .map((p) => p.potencialHidrogeno!)
        .toList();
    //final tempValues = plants.map((p) => p.temperatura).toList();
    final tempValues = plants
        .where((p) =>  p.temperatura > 0)
        .map((p) => p.temperatura)
        .toList();
    //final ceValues = plants.map((p) => p.conductividadElectrica ?? 0.0).toList();
    final ceValues = plants
        .where((p) => p.conductividadElectrica != null && p.conductividadElectrica! > 0)
        .map((p) => p.conductividadElectrica!)
        .toList();
    //final oxyValues = plants.map((p) => p.oxigenoDisuelto ?? 0.0).toList();
    final oxyValues = plants
        .where((p) => p.oxigenoDisuelto != null && p.oxigenoDisuelto! > 0)
        .map((p) => p.oxigenoDisuelto!)
        .toList();

    return DashboardMetrics(
      avgPH: _average(phValues),
      avgTemperature: _average(tempValues),
      avgConductivity: _average(ceValues),
      avgOxygen: _average(oxyValues),
      healthyCount: plants.where((p)=> p.estadoPlanta == true).length,
      alertCount: plants.where((p)=> p.estadoPlanta == false).length,
    );
  }

  static double _average(List<double> values) {
    if (values.isEmpty) return 0;
    return values.reduce((a, b) => a + b) / values.length;
  }

}