part of 'crud_firestore_bloc.dart';

abstract class CrudFirestoreEvent extends Equatable {
  const CrudFirestoreEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

/*
*******************************************************************
* CRUD operation for a simple document, element of a collection.
*******************************************************************
*  */
class CreateFirestoreDocument extends CrudFirestoreEvent{
  final String documentName;
  final String collectionName;
  final Map firestoreCollection;
  const CreateFirestoreDocument(this.documentName, this.collectionName, this.firestoreCollection);
  @override
  // TODO: implement props
  List<Object?> get props => [documentName, collectionName, firestoreCollection];
}

class ReadFirestoreDocument extends CrudFirestoreEvent{
  final String documentName;
  final String collectionName;
  const ReadFirestoreDocument(this.documentName, this.collectionName);
  @override
  // TODO: implement props
  List<Object?> get props => [documentName, collectionName];
}

class DocumentLoaded extends CrudFirestoreEvent{
  final GenericCollection crudCollection;
  const DocumentLoaded(this.crudCollection);
  @override
  // TODO: implement props
  List<Object?> get props => [crudCollection];
}

class UpdateFirestoreDocument extends CrudFirestoreEvent{
  final String collectionName;
  final GenericCollection firestoreCollection;
  final String documentName;

  const UpdateFirestoreDocument(this.collectionName, this.firestoreCollection, this.documentName);
  @override
  // TODO: implement props
  List<Object?> get props => [collectionName, firestoreCollection, documentName];
}

class DeleteFirestoreDocument extends CrudFirestoreEvent{
  final String documentName;
  final String collectionName;
  const DeleteFirestoreDocument(this.documentName, this.collectionName);
  @override
  // TODO: implement props
  List<Object?> get props => [documentName, collectionName];
}


/*
*******************************************************************
* END
*******************************************************************
*  */

/*
*******************************************************************
* CRUD operation for a COLLECTION
*******************************************************************
*  */

class CreateFirestoreCollection extends CrudFirestoreEvent{
  final String collectionPath;
  final GenericCollection firestoreCollection;
  const CreateFirestoreCollection(this.collectionPath, this.firestoreCollection);
  @override
  // TODO: implement props
  List<Object?> get props => [collectionPath, firestoreCollection];
}

class ReadFirestoreCollectionSnapshot extends CrudFirestoreEvent{
  final String collectionPath;
  final int nroElementos;
  const ReadFirestoreCollectionSnapshot(this.collectionPath, this.nroElementos);
  @override
  // TODO: implement props
  List<Object?> get props => [collectionPath, nroElementos];
}

class ReadFirestoreCollectionDocumentwithGET extends CrudFirestoreEvent{
  final String collectionPath;
  final int nroElementos;
  const ReadFirestoreCollectionDocumentwithGET(this.collectionPath, this.nroElementos);
  @override
  // TODO: implement props
  List<Object?> get props => [collectionPath, nroElementos];
}

class CollectionLoaded extends CrudFirestoreEvent{
  final List<GenericCollection> crudCollection;
  const CollectionLoaded(this.crudCollection);
  @override
  // TODO: implement props
  List<Object?> get props => [crudCollection];
}

/*
*******************************************************************
* END
*******************************************************************
*  */


/*
*******************************************************************
* SEARCH OPERATIONS INTO FIRESTORES
*******************************************************************
*  */

class SearchRecipeList extends CrudFirestoreEvent{
  final String recipeName;
  final String collectionName;
  const SearchRecipeList(this.recipeName, this.collectionName);

  @override
  // TODO: implement props
  List<Object?> get props => [recipeName, collectionName];
}

class SearchRecipeWithID extends CrudFirestoreEvent{
  final String collectionName;
  final String userID;
  final int nroElementos;
  const SearchRecipeWithID(this.collectionName, this.userID, this.nroElementos);

  @override
  // TODO: implement props
  List<Object?> get props => [collectionName, userID, nroElementos];
}