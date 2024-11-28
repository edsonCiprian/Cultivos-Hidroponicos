part of 'sign_up_bloc.dart';

abstract class SignUpEvent extends Equatable {
  const SignUpEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SignupEmailChanged extends SignUpEvent{
  final String email;
  const SignupEmailChanged(this.email);

  @override
  // TODO: implement props
  List<Object?> get props => [email];
}

class SignupPasswordChanged extends SignUpEvent{
  final String password;
  const SignupPasswordChanged(this.password);

  @override
  // TODO: implement props
  List<Object?> get props => [password];
}

class SignupConfirmedPasswordChanged extends SignUpEvent{
  final String confirmedPassword;
  const SignupConfirmedPasswordChanged(this.confirmedPassword);

  @override
  // TODO: implement props
  List<Object?> get props => [confirmedPassword];
}

class SignupSubmitted extends SignUpEvent{
  const SignupSubmitted();
}