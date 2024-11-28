part of 'sign_up_bloc.dart';

enum ConfirmPasswordValidationError{invalid}

class SignUpState extends Equatable {
  //Atributos
  final Email email;
  final Password password;
  final ConfirmedPassword confirmedPassword;
  final FormzSubmissionStatus status;
  final bool isValid;

  const SignUpState({
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.confirmedPassword = const ConfirmedPassword.pure(),
    this.status = FormzSubmissionStatus.initial,
    this.isValid = false,
});

  @override
  // TODO: implement props
  List<Object?> get props => [email, password, confirmedPassword, status, isValid];

  SignUpState copyWith({
    Email ? email,
    Password ? password,
    ConfirmedPassword? confirmedPassword,
    FormzSubmissionStatus ? status,
    bool ? isValid,
  }){
    return SignUpState(
        email: email ?? this.email,
        password: password?? this.password,
        confirmedPassword:  confirmedPassword?? this.confirmedPassword,
        status: status?? this.status,
        isValid: isValid?? this.isValid
    );
  }

}
