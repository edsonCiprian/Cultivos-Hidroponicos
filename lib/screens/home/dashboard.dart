import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';
import '../../bloc/dashboard/dashboard_bloc.dart';
import '../../bloc/dashboard/dashboard_state.dart';
import '../../bloc/dashboard/dashboard_event.dart';
import '../../widgets/reportes/loading_indicator.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({Key? key}) : super(key: key);

  static Page page() => const MaterialPage<void>(child: DashboardPage());

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final repo = RepositoryProvider.of<SensoresRepository>(context);
        return DashboardBloc(sensoresRepository: repo)
          ..add(const LoadDashboard(collectionPath: 'plantas', limit: 1));
      },
      child: const DashboardView(),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard", style: TextStyle(color: Colors.black)),
        backgroundColor: const Color(0xffd9eafc),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.black54),
            onPressed: () => context.read<DashboardBloc>().add(
              const LoadDashboard(collectionPath: 'plantas', limit: 1),
            ),
          ),
        ],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state is DashboardInitial || state is DashboardLoading) {
            return LoadingIndicator();
          }
          if (state is DashboardError) {
            return Container(
              color: const Color(0xffd9eafc),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(state.message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16, color: Colors.black87)),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<DashboardBloc>().add(
                        const LoadDashboard(collectionPath: 'plantas', limit: 1),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(35),
                        ),
                      ),
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is DashboardLoaded) {
            return _DashboardContent(state: state);
          }
          return const SizedBox();
        },
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  final DashboardLoaded state;

  const _DashboardContent({Key? key, required this.state}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final metrics = state.metrics;
    return Container(
      color: const Color(0xffd9eafc),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<DashboardBloc>().add(
            const LoadDashboard(collectionPath: 'plantas', limit: 1),
          );
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFilterChips(context),
              const SizedBox(height: 12),
              _buildMetricsGrid(metrics),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text('Plantas (${state.filteredPlants.length})',
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87)),
              ),
              const SizedBox(height: 8),
              ...state.filteredPlants.map(
                (plant) => _PlantCard(plant: plant),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _FilterChip(
            label: 'Todos',
            selected: context.select(
              (DashboardBloc b) => b.activeFilter == null,
            ),
            onSelected: () => context.read<DashboardBloc>().add(
              const FilterPlantsByStatus(),
            ),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Saludable',
            selected: context.select(
              (DashboardBloc b) => b.activeFilter == 'Saludable',
            ),
            onSelected: () => context.read<DashboardBloc>().add(
              const FilterPlantsByStatus(statusFilter: 'Saludable'),
            ),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Alerta',
            selected: context.select(
              (DashboardBloc b) => b.activeFilter == 'Alerta',
            ),
            onSelected: () => context.read<DashboardBloc>().add(
              const FilterPlantsByStatus(statusFilter: 'Alerta'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid(DashboardMetrics metrics) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _MetricCard(
              title: 'pH Promedio',
              value: metrics.avgPH.toStringAsFixed(1),
              iconPath: 'assets/ph-meter.png',
            )),
            const SizedBox(width: 8),
            Expanded(child: _MetricCard(
              title: 'Temp. Promedio',
              value: '${metrics.avgTemperature.toStringAsFixed(1)}°C',
              iconPath: 'assets/warm.png',
            )),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _MetricCard(
              title: 'Conductividad',
              value: metrics.avgConductivity.toStringAsFixed(1),
              iconPath: 'assets/speed.png',
            )),
            const SizedBox(width: 8),
            Expanded(child: _MetricCard(
              title: 'Oxígeno Disuelto',
              value: metrics.avgOxygen.toStringAsFixed(1),
              iconPath: 'assets/oxygen-saturation.png',
            )),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _MetricCard(
              title: 'Saludables',
              value: '${metrics.healthyCount}',
              iconPath: '',
              isStatus: true,
              statusOk: true,
            )),
            const SizedBox(width: 8),
            Expanded(child: _MetricCard(
              title: 'En Alerta',
              value: '${metrics.alertCount}',
              iconPath: '',
              isStatus: true,
              statusOk: false,
            )),
          ],
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _FilterChip({
    Key? key,
    required this.label,
    required this.selected,
    required this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      selectedColor: Colors.green[100],
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: selected ? Colors.green[800] : Colors.black54,
        fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(35),
        side: BorderSide(
          color: selected ? Colors.green : Colors.white70,
          width: 2,
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String iconPath;
  final bool isStatus;
  final bool statusOk;

  const _MetricCard({
    Key? key,
    required this.title,
    required this.value,
    this.iconPath = '',
    this.isStatus = false,
    this.statusOk = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.white70, width: 12),
        borderRadius: BorderRadius.circular(35),
      ),
      color: Colors.white,
      margin: const EdgeInsets.all(2),
      elevation: 20,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isStatus)
              Container(
                height: 40,
                width: 40,
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: statusOk
                      ? Colors.green.withValues(alpha: 0.1)
                      : Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  statusOk ? Icons.check_circle : Icons.warning,
                  color: statusOk ? Colors.green : Colors.red,
                  size: 24,
                ),
              )
            else
              Container(
                height: 40,
                width: 40,
                margin: const EdgeInsets.only(bottom: 8),
                child: Image.asset(iconPath),
              ),
            Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                    color: isStatus
                        ? (statusOk ? Colors.green : Colors.red)
                        : Colors.black)),
            const SizedBox(height: 4),
            Text(title,
                style: const TextStyle(
                    fontSize: 13, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}

class _PlantCard extends StatelessWidget {
  final dynamic plant;

  const _PlantCard({Key? key, required this.plant}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isHealthy = plant.estadoPlanta == true;
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: isHealthy ? Colors.white70 : Colors.white70,
          width: 12,
        ),
        borderRadius: BorderRadius.circular(35),
      ),
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 20,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: isHealthy
                    ? Colors.green.withValues(alpha: 0.1)
                    : Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                isHealthy ? Icons.yard : Icons.warning_amber_rounded,
                color: isHealthy ? Colors.green : Colors.red,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(plant.id.length > 12
                      ? 'Planta ${plant.id.substring(0, 8)}...'
                      : 'Planta ${plant.id}',
                      style: const TextStyle(
                          fontWeight: FontWeight.w900, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    children: [
                      _SensorBadge(
                          label: 'pH',
                          value: plant.potencialHidrogeno?.toStringAsFixed(1) ?? '--'),
                      _SensorBadge(
                          label: 'Temp',
                          value: '${plant.temperatura?.toStringAsFixed(1) ?? '--'}°C'),
                      _SensorBadge(
                          label: 'CE',
                          value: '${plant.conductividadElectrica?.toStringAsFixed(1) ?? '--'}'),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isHealthy ? Colors.green : Colors.red,
                borderRadius: BorderRadius.circular(35),
              ),
              child: Text(
                isHealthy ? 'Bien' : 'Alerta',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SensorBadge extends StatelessWidget {
  final String label;
  final String value;

  const _SensorBadge({Key? key, required this.label, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$label: ',
            style: const TextStyle(fontSize: 12, color: Colors.black54)),
        Text(value,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: Colors.black)),
      ],
    );
  }
}
