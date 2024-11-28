part of 'app_bloc.dart';

abstract class AppEvent extends Equatable {
  const AppEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AppLogoutRequested extends AppEvent{}

class AppUserChanged extends AppEvent{

  @visibleForTesting
  const AppUserChanged(this.user);
  final User user;

  @override
  // TODO: implement props
  List<Object?> get props => [user];
}
