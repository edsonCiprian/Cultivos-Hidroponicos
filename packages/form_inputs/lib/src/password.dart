import 'package:formz/formz.dart';

enum PasswordValidationError{
  invalid
}

class Password extends FormzInput<String, PasswordValidationError>{
  const Password.pure() : super.pure('');
  // const Password.dirty([String value = '']):super.dirty(value);
  const Password.dirty([super.value = '']) : super.dirty();

  static final _passwordRegExp =
  // RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$');
  RegExp(r'.{8,}$');

  @override
  PasswordValidationError? validator(String? value) {
    // TODO: implement validator
    if (_passwordRegExp.hasMatch(value ?? '')) {
      return null;
    } else {
      return PasswordValidationError.invalid;
    }
  }
}