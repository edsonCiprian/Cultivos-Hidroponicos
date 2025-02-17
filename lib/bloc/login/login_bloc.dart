import 'dart:async';

import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthenticationRepository _repositorioAutenticacion;

  //Constructor
  LoginBloc({required AuthenticationRepository repositorioAutenticacion,
    }) : _repositorioAutenticacion = repositorioAutenticacion,
        super(const LoginState()) {
    on<LoginEmailChanged>(_onLoginEmailChanged);
    on<LoginPasswordChanged>(_onLoginPasswordChanged);
    on<LoginSubmitted>(_onLoginSubmitted);
    on<LoginWithGoogle>(_onLoginWithGoogle);
    //on<LoginWithCredentials>(_onLoginWithCredentials);
  }



  void _onLoginEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
    final emailInput = Email.dirty(event.email);
    emit(
      state.copyWith(
        email: emailInput,
        isValid: Formz.validate([emailInput, state.password]),
      )
    );
  }

  void  _onLoginPasswordChanged(LoginPasswordChanged event, Emitter<LoginState> emit) {
    final passwordInput = Password.dirty(event.password);

    emit(
      state.copyWith(
        password: passwordInput,
        isValid: Formz.validate([state.email, passwordInput]),
      ),
    );
  }



  Future<void> _onLoginSubmitted(LoginSubmitted event, Emitter<LoginState> emit) async{
    if(state.isValid){
      emit( state.copyWith(status: FormzSubmissionStatus.inProgress));
      try{
        await _repositorioAutenticacion.logInWithEmailAndPassword(
            email: state.email.value,
            //password: '1234567');
            password: state.password.value);
        emit(state.copyWith(status: FormzSubmissionStatus.success));
      }on Exception catch(_){
        emit(state.copyWith(status: FormzSubmissionStatus.failure));
      }
    }
  }

  FutureOr<void> _onLoginWithGoogle(LoginWithGoogle event, Emitter<LoginState> emit) async{
    emit(state.copyWith(status: FormzSubmissionStatus.inProgress));
    try{
      await _repositorioAutenticacion.logInWithGoogle();
      emit(state.copyWith(status: FormzSubmissionStatus.success));
    }catch (e){

      emit(state.copyWith(status: FormzSubmissionStatus.failure));
    }
  }


}
