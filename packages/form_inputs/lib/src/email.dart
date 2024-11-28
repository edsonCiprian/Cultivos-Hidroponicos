

import 'package:formz/formz.dart';

enum EmailValidationError{
  invalid
}

class Email extends FormzInput<String, EmailValidationError>{
  const Email.pure() : super.pure('');

  // const Email.dirty([String value = '']): super.dirty(value);
  const Email.dirty([super.value = '']) : super.dirty();

 /*static final RegExp _emailRegExp = RegExp(
    r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$',
  );*/
  static final RegExp _emailRegExp = RegExp(
    r'\S+@\S+\.\S+',
  );
  @override
  EmailValidationError? validator(String? value) {
    // TODO: implement validator
    return _emailRegExp.hasMatch(value ?? '')
        ? null
        :EmailValidationError.invalid;
  }
}