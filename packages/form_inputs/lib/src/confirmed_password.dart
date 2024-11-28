

import 'package:formz/formz.dart';

import 'password.dart';

enum ConfirmedPasswordValidationError{
  invalid
}

class ConfirmedPassword extends FormzInput<String, ConfirmedPasswordValidationError>{

  final String password;
  const ConfirmedPassword.pure({this.password = ''}) : super.pure('');
  const ConfirmedPassword.dirty({required this.password, String value =''}):
        super.dirty(value);

  @override
  ConfirmedPasswordValidationError? validator(String value) {
    // TODO: implement validator
    print(value);
    print(password);
    if (password == value) {

      return null;
    } else {
      return ConfirmedPasswordValidationError.invalid;
    }
  }
}