import 'package:formz/formz.dart';

enum MinValueValidator{
  invalid
}

class MinValue extends FormzInput<String, MinValueValidator>{

  const MinValue.pure() : super.pure('');
  
  const MinValue.dirty([String value = '']):super.dirty(value);
  
  static final RegExp _minValueRegExp = RegExp(r'^[0-9]+([.][0-9]+)?$');
  @override
  MinValueValidator? validator(String value) {
    // TODO: implement validator
    return _minValueRegExp.hasMatch(value ?? '')
        ? null : MinValueValidator.invalid;
  }
}