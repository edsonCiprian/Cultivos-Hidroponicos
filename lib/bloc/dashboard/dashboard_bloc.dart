import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:realtime_repository/realtime_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final SensoresRepository _sensoresRepository;
  StreamSubscription? _plantsSubscription;
  StreamSubscription? _rangesSubscription;
  String? _currentCollectionPath;
  String? _activeFilter;
  List<Plantas> _rawPlants = const [];
  SensoresRangeSettings? _ranges;

  String? get activeFilter => _activeFilter;

  DashboardBloc({required SensoresRepository sensoresRepository})
      : _sensoresRepository = sensoresRepository,
        super(DashboardInitial()) {
    on<LoadDashboard>(_onLoadDashboard);
    on<RefreshDashboard>(_refreshDashboard);
    on<FilterPlantsByStatus>(_onFilterByStatus);
    on<SelectPlant>(_onSelectPlant);
    on<PlantsUpdated>(_onPlantsUpdated);
    on<SensorRangesUpdated>(_onSensorRangesUpdated);
    on<PlantsLoadFailed>(_onPlantsLoadFailed);
  }

  @override
  Future<void> close() {
    _plantsSubscription?.cancel();
    _rangesSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadDashboard(
    LoadDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    if (_currentCollectionPath != event.collectionPath) {
      await _plantsSubscription?.cancel();
      _currentCollectionPath = event.collectionPath;
    }
    emit(DashboardLoading());
    try {
      await _plantsSubscription?.cancel();
      await _rangesSubscription?.cancel();

      _rangesSubscription = _sensoresRepository
          .readCollectionSnapshot('ConfiguracionSistema', 1)
          .listen(
        (collection) {
          if (collection.isNotEmpty &&
              collection.first is SensoresRangeSettings) {
            add(SensorRangesUpdated(
              ranges: collection.first as SensoresRangeSettings,
            ));
          }
        },
        onError: (error) {
          // Sin rangos, se usa estadoPlanta de Firestore.
        },
      );

      _plantsSubscription = _sensoresRepository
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

  void _onPlantsUpdated(PlantsUpdated event, Emitter<DashboardState> emit) {
    _rawPlants = event.plants;
    _emitLoaded(emit);
  }

  void _onSensorRangesUpdated(
    SensorRangesUpdated event,
    Emitter<DashboardState> emit,
  ) {
    _ranges = event.ranges;
    if (_rawPlants.isNotEmpty || state is DashboardLoaded) {
      _emitLoaded(emit);
    }
  }

  void _emitLoaded(Emitter<DashboardState> emit) {
    final evaluated = _evaluatePlants(_rawPlants, _ranges);
    final filtered = _applyFilter(evaluated, _activeFilter);
    emit(DashboardLoaded(
      plants: evaluated,
      filteredPlants: filtered,
      lastUpdate: DateTime.now(),
      ranges: _ranges,
    ));
  }

  void _onPlantsLoadFailed(
    PlantsLoadFailed event,
    Emitter<DashboardState> emit,
  ) {
    emit(DashboardError(message: event.message));
  }

  void _refreshDashboard(RefreshDashboard event, Emitter<DashboardState> emit) {
    add(LoadDashboard(
      collectionPath: _currentCollectionPath ?? 'plantas',
      limit: 1,
    ));
  }

  void _onFilterByStatus(
    FilterPlantsByStatus event,
    Emitter<DashboardState> emit,
  ) {
    _activeFilter = event.statusFilter;
    final currentState = state;
    if (currentState is DashboardLoaded) {
      final filtered = _applyFilter(currentState.plants, _activeFilter);
      emit(DashboardLoaded(
        plants: currentState.plants,
        filteredPlants: filtered,
        lastUpdate: currentState.lastUpdate,
        ranges: currentState.ranges,
      ));
    }
  }

  void _onSelectPlant(SelectPlant event, Emitter<DashboardState> emit) {}

  List<Plantas> _evaluatePlants(
    List<Plantas> plants,
    SensoresRangeSettings? ranges,
  ) {
    if (ranges == null) return plants;
    return plants
        .map((p) => p.copyWith(estadoPlanta: ranges.isPlantHealthy(p)))
        .toList();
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
