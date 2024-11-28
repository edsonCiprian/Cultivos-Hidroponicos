import 'dart:async';


import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  //Atributos
  final AuthenticationRepository _repositorioAutenticacion;
  
  SignUpBloc({required AuthenticationRepository repositorioAutenticacion}) :
        _repositorioAutenticacion = repositorioAutenticacion,
        super(const SignUpState()) {
    
        on<SignupEmailChanged>(_onSignupEmailChanged);
        on<SignupPasswordChanged>(_onSignupPasswordChanged);
        on<SignupConfirmedPasswordChanged>(_onSignupConfirmedPasswordChanged);
        on<SignupSubmitted>(_onSignupSubmitted);
  }
  

  FutureOr<void> _onSignupEmailChanged(SignupEmailChanged event, Emitter<SignUpState> emit) {
    final email = Email.dirty(event.email);
    emit(
      state.copyWith(
        email: email,
        isValid: Formz.validate([email, state.password, state.confirmedPassword]),
      ),
    );
  }
  

  FutureOr<void> _onSignupPasswordChanged(SignupPasswordChanged event, Emitter<SignUpState> emit) {
    final passwordSignup = Password.dirty(event.password);
    final confirmedPassword = ConfirmedPassword.dirty(password: passwordSignup.value, value: state.confirmedPassword.value);
    
    emit(
      state.copyWith(
        password: passwordSignup,
        confirmedPassword: confirmedPassword,
        isValid: Formz.validate([state.email, passwordSignup, confirmedPassword]),
      ),
    );
  }
  
  

  FutureOr<void> _onSignupConfirmedPasswordChanged(SignupConfirmedPasswordChanged event, Emitter<SignUpState> emit) {
    final confirmedPassword = ConfirmedPassword.dirty(
      password: state.password.value,
      value: event.confirmedPassword,
    );
    
    emit(
      state.copyWith(
        confirmedPassword: confirmedPassword,
        isValid: Formz.validate([
          state.email,
          state.password,
          confirmedPassword
        ]),
      ),
    );
  }
  
  

  FutureOr<void> _onSignupSubmitted(SignupSubmitted event, Emitter<SignUpState> emit) async{

    if(!state.isValid) return;
    emit(
      state.copyWith(status: FormzSubmissionStatus.inProgress),
    );
    try{
      print("***************** mail ********+");
      print(state.email.value);
      print(state.password.value);
      print(state.confirmedPassword.value);

      await _repositorioAutenticacion.signUp(
          email: state.email.value, password: state.password.value);
      emit(state.copyWith(status: FormzSubmissionStatus.success));
    }on Exception catch(_){
      emit(state.copyWith(status: FormzSubmissionStatus.failure));
    }
  }
}
