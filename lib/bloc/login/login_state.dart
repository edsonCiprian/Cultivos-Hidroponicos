part of 'login_bloc.dart';

class LoginState extends Equatable {
  final FormzSubmissionStatus status;
  final Email email;
  final Password password;
  final bool isValid;
  final String? errorMessage;
  
  const LoginState({
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.status = FormzSubmissionStatus.initial,
    this.isValid = false,
    this.errorMessage,
  });
  
  LoginState copyWith({
    Email ? email,
    Password ? password,
    FormzSubmissionStatus? status,
    bool? isValid,
    String? errorMessage,
  }){
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      status: status ?? this.status,
      isValid: isValid ?? this.isValid,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
  
  @override
  // TODO: implement props
  List<Object?> get props => [email, password, status, isValid, errorMessage];
}
