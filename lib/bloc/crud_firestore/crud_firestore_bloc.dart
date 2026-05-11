import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:realtime_repository/realtime_repository.dart';

part 'crud_firestore_event.dart';
part 'crud_firestore_state.dart';


/*
Implementación pendiente, bloc genérico que podría usarse en todas las consultas

 */


class CrudFirestoreBloc extends Bloc<CrudFirestoreEvent, CrudFirestoreState> {

  final SensoresRepository _sensoresRepository;
  StreamSubscription? _streamSubscription;
  
  
  CrudFirestoreBloc({required SensoresRepository sensoresRepository}) :
        _sensoresRepository = sensoresRepository,    
        super(LoadingCrudFirestoreState()) {
          // TODO: implement event handler
          //on<CreateFirestoreDocument>(_onCreateFirestoreDocument);
          on<ReadFirestoreDocument>(_onReadFirestoreDocument);
          on<DocumentLoaded>(_onDocumentLoaded);
          on<UpdateFirestoreDocument>(_onUpdateFirestoreDocument);
          /*on<DeleteFirestoreDocument>(_onDeleteFirestoreDocument);*/

          on<CreateFirestoreCollection>(_onCreateFirestoreCollection);
          on<ReadFirestoreCollectionSnapshot>(_onReadFirestoreCollectionSnapshot);
          on<ReadFirestoreCollectionDocumentwithGET>(_onReadFirestoreCollectionDocumentwithGET);
          on<CollectionLoaded>(_onCollectionLoaded);

          // TODO: Busqueda: de recetas dentro de la colección
          on<SearchRecipeList>(_onSearchRecipeList);
          on<SearchRecipeWithID>(_onSearchRecipeWithID);

  }

  /*FutureOr<void> _onCreateFirestoreDocument(CreateFirestoreDocument event, Emitter<CrudFirestoreState> emit)asyn {
    try{
      emit(CreatingFirestoreDocument());
      _streamSubscription?.cancel();
      _sensoresRepository.ReadSensoresStatus(event.path,event.collectionName, event.firestoreCollection);
    } on Exception{}
  }*/

  FutureOr<void> _onReadFirestoreDocument(ReadFirestoreDocument event, Emitter<CrudFirestoreState> emit) async{
    try{
      emit(LoadingCrudFirestoreState());
      _streamSubscription?.cancel();
      _sensoresRepository.readDocument(event.documentName, event.collectionName).listen(
              (genericCollection) =>  add(DocumentLoaded(genericCollection)));
    }on Exception catch(_){
      emit(FailLoadingCrudFirestoreState());
    }
  }

  FutureOr<void> _onDocumentLoaded(DocumentLoaded event, Emitter<CrudFirestoreState> emit) {
    emit(LoadedCrudFirestoreState(event.crudCollection));
  }

  FutureOr<void> _onReadFirestoreCollectionSnapshot(ReadFirestoreCollectionSnapshot event, Emitter<CrudFirestoreState> emit)async {
    await _streamSubscription?.cancel();
    try{
      emit(LoadingCrudFirestoreState());
      //_streamSubscription?.cancel();
      await  _sensoresRepository.readCollectionSnapshot(event.collectionPath, event.nroElementos).listen(
              (genericCollection) => add(CollectionLoaded(genericCollection)));
    }on Exception{
      emit(FailLoadingCrudFirestoreState());
    }
  }

  FutureOr<void> _onCollectionLoaded(CollectionLoaded event, Emitter<CrudFirestoreState> emit) {
    emit(LoadedCrudFirestoreCollectionState(event.crudCollection));
  }

  @override
  Future<void> close() {
    // TODO: implement close
    
    return super.close();
  }


  FutureOr<void> _onUpdateFirestoreDocument(UpdateFirestoreDocument event, Emitter<CrudFirestoreState> emit)async  {
    print(event.firestoreCollection.toString());
    try {

      // print("Impresión desde el bloc:");
      // print((event.firestoreCollection as Receta).ingredientes.toString());
      await _sensoresRepository.updateDocument(
          event.firestoreCollection, event.collectionName, event.documentName);
    }on Exception catch(_){
      print("failure");
    }
  }


  FutureOr<void> _onCreateFirestoreCollection(CreateFirestoreCollection event, Emitter<CrudFirestoreState> emit) async{
    try{
      await _sensoresRepository.createDocumentIntoCollection(event.firestoreCollection, event.collectionPath);
    }on Exception catch(_){
      print("failure");
    }
  }

  FutureOr<void> _onSearchRecipeList(SearchRecipeList event, Emitter<CrudFirestoreState> emit) {
    try{
      emit(LoadingCrudFirestoreState());
      _streamSubscription?.cancel();
      _sensoresRepository.searchSimilarities(event.recipeName, event.collectionName).listen(
              (genericCollection) => add(CollectionLoaded(genericCollection)));
    }on Exception{
      emit(FailLoadingCrudFirestoreState());
    }
  }

  FutureOr<void> _onReadFirestoreCollectionDocumentwithGET(ReadFirestoreCollectionDocumentwithGET event, Emitter<CrudFirestoreState> emit)async {
    try{
      emit(LoadingCrudFirestoreState());
      // _streamSubscription?.cancel();
      await _sensoresRepository.readCollectionDocuemntWithGet(event.collectionPath, event.nroElementos).then(
              (genericCollection) => add(CollectionLoaded(genericCollection)));
    }on Exception{
      emit(FailLoadingCrudFirestoreState());
    }
  }




  FutureOr<void> _onSearchRecipeWithID(SearchRecipeWithID event, Emitter<CrudFirestoreState> emit) async{
    try{
      emit(LoadingCrudFirestoreState());
      //_streamSubscription?.cancel();
      await _sensoresRepository.searchRecipeWithIDFirestore(event.collectionName, event.userID, event.nroElementos).listen(
              (genericCollection) => add(CollectionLoaded(genericCollection)));
    }on Exception{
      emit(FailLoadingCrudFirestoreState());
    }
  }
}
