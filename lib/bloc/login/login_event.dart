part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoginEmailChanged extends LoginEvent{
  const LoginEmailChanged(this.email);
  final String email;

  @override
  // TODO: implement props
  List<Object?> get props => [email];
}

class LoginPasswordChanged extends LoginEvent{
  const LoginPasswordChanged(this.password);
  final String password;

  @override
  // TODO: implement props
  List<Object?> get props => [password];
}

class LoginSubmitted extends LoginEvent{
  const LoginSubmitted();
}

class LoginWithGoogle extends LoginEvent{
  const LoginWithGoogle();
}

class LoginWithCredentials extends LoginEvent{
  const LoginWithCredentials();
}
