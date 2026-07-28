import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final SensoresRepository _sensoresRepository;
  StreamSubscription? _streamSubscription;
  String? _currentCollectionPath;
  String? _activeFilter;
  String? get activeFilter => _activeFilter;

  DashboardBloc({required SensoresRepository sensoresRepository})
      :_sensoresRepository = sensoresRepository,
        super(DashboardInitial()){
    on<LoadDashboard>(_onLoadDashboard);
    on<RefreshDashboard>(_refreshDashboard);
    on<FilterPlantsByStatus>(_onFilterByStatus);
    on<SelectPlant>(_onSelectPlant);
    on<PlantsUpdated>(_onPlantsUpdated);
    on<PlantsLoadFailed>(_onPlantsLoadFailed);
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadDashboard(
      LoadDashboard event,
      Emitter<DashboardState> emit
      ) async {
    if (_currentCollectionPath != event.collectionPath) {
      await _streamSubscription?.cancel();
      _currentCollectionPath = event.collectionPath;
    }
    emit(DashboardLoading());
    try {
      await _streamSubscription?.cancel();
      _streamSubscription = _sensoresRepository
          .readCollectionSnapshot(event.collectionPath, event.limit)
          .listen(
            (genericCollection) {
              add(PlantsUpdated(plants: genericCollection.cast<Plantas>()));
            },
            onError: (error) {
              add(PlantsLoadFailed(
                message: 'Error al cargar plantas: ${error.toString()}',
              ));
            },
          );
    } on Exception catch (e) {
      emit(DashboardError(message: e.toString()));
    }
  }

  void _onPlantsUpdated(
      PlantsUpdated event,
      Emitter<DashboardState> emit) {
    final filtered = _applyFilter(event.plants, _activeFilter);
    emit(DashboardLoaded(
      plants: event.plants,
      filteredPlants: filtered,
      lastUpdate: DateTime.now(),
    ));
  }

  void _onPlantsLoadFailed(
      PlantsLoadFailed event,
      Emitter<DashboardState> emit) {
    emit(DashboardError(message: event.message));
  }

  void _refreshDashboard(
      RefreshDashboard event,
      Emitter<DashboardState> emit) {
    add(LoadDashboard(
      collectionPath: _currentCollectionPath ?? 'plants',
    ));
  }

  void _onFilterByStatus(
      FilterPlantsByStatus event,
      Emitter<DashboardState> emit) {
    _activeFilter = event.statusFilter;
    final currentState = state;
    if (currentState is DashboardLoaded) {
      final filtered = _applyFilter(currentState.plants, _activeFilter);
      emit(DashboardLoaded(
        plants: currentState.plants,
        filteredPlants: filtered,
        lastUpdate: currentState.lastUpdate,
      ));
    }
  }

  void _onSelectPlant(
      SelectPlant event,
      Emitter<DashboardState> emit) {
  }

  List<Plantas> _applyFilter(List<Plantas> plants, String? filter) {
    if (filter == null || filter.isEmpty) return plants;
    return plants.where((p) {
      if (filter == 'Saludable') return p.estadoPlanta == true;
      if (filter == 'Alerta') return p.estadoPlanta == false;
      return true;
    }).toList();
  }
}
