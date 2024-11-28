part of 'crud_firestore_bloc.dart';

abstract class CrudFirestoreState extends Equatable {
  const CrudFirestoreState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CrudFirestoreInitial extends CrudFirestoreState {
  @override
  List<Object> get props => [];
}

class LoadCrudFirestoreState extends CrudFirestoreState{}

class LoadingCrudFirestoreState extends CrudFirestoreState{}
class CreatingFirestoreDocument extends CrudFirestoreState{}

class LoadedCrudFirestoreState extends CrudFirestoreState{
  //final String queryPath;
  final GenericCollection crudCollection;
  const LoadedCrudFirestoreState( this.crudCollection);

  @override
  // TODO: implement props
  List<Object?> get props => [ crudCollection];
}

class LoadedCrudFirestoreCollectionState extends CrudFirestoreState{
  //final String queryPath;
  final List<GenericCollection> crudCollection;
  const LoadedCrudFirestoreCollectionState( this.crudCollection);

  @override
  // TODO: implement props
  List<Object?> get props => [ crudCollection];
}

class FailLoadingCrudFirestoreState extends CrudFirestoreState{}