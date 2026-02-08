import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hydro_app/screens/app/new_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'bloc/bloc_observer.dart';
import 'api/firebase_api.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppblocObserver();
  await Firebase.initializeApp();
  await FirebaseApi().initNotifications();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  final authenticationRepository = AuthenticationRepository();
  await authenticationRepository.user.first;

  runApp(NewApp(repositorioAutenticacion: authenticationRepository,));
}
