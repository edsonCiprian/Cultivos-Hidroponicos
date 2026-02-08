import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';

part 'censar_datos_state.dart';
part 'censar_datos_event.dart';

class CensarDatosBloc extends Bloc<CensarDatosEvent, CensarDatosState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CensarDatosBloc() : super(CensarDatosInitial()){
    on<SaveDatosCensados>(_onSaveDocument);
  }

  FutureOr<void> _onSaveDocument(
      SaveDatosCensados event,
      Emitter<CensarDatosState> emit
  ) async {
    int codigoTarea = 0;
    if(event.accion == 'plantas'){
      codigoTarea = 1;
    } else if(event.accion == 'tanque'){
      codigoTarea = 2;
    } else if(event.accion == 'medio'){
      codigoTarea = 3;
    } else if(event.accion == 'germinador'){
      codigoTarea = 4;
    }
    final PeticionesAppEntity censarDatos = await PeticionesAppEntity(
      codigoTarea: codigoTarea,
      descripcionTarea: event.accion,
      estadoTarea: 'pendiente',
      timestamp: Timestamp.now(),
    );
    emit(CensarDatosSaving());

    try{
      await _firestore
          .collection('PeticionesApp')
          .doc(censarDatos.id)
          .set(censarDatos.toMap());
      emit(CensarDatosSaved());
    }on FirebaseException catch(e){
      emit(CensarDatosError(e.message ?? 'Error'));
    }
  }
}