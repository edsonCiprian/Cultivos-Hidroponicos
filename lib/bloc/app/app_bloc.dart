import 'dart:async';

import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final AuthenticationRepository _repositorioAutenticacion;
  late final StreamSubscription<User> _userSubscription;

  AppBloc({required AuthenticationRepository repositorioAutenticacion}) :
      _repositorioAutenticacion = repositorioAutenticacion,
        super(
          repositorioAutenticacion.currentUser.isNotEmpty ?
              AppState.authenticated(repositorioAutenticacion.currentUser):
              const AppState.unAuthenticated(),
      ) {

    on<AppUserChanged>(_onUserChanged);
    on<AppLogoutRequested>(_onLogoutRequested);
    _userSubscription = _repositorioAutenticacion.user.listen((user) => add(AppUserChanged(user)));
  }

  void _onUserChanged(AppUserChanged event, Emitter<AppState> emit){
    emit(
      event.user.isNotEmpty ?
          AppState.authenticated(event.user):
          const AppState.unAuthenticated(),
    );
  }
  void _onLogoutRequested(AppLogoutRequested event, Emitter<AppState> emit){
    unawaited(_repositorioAutenticacion.logOut());
  }

  @override
  Future<void> close() {
    // TODO: implement close
    _userSubscription.cancel();
    return super.close();
  }

}
