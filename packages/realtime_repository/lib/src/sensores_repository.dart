import 'dart:async';

import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:realtime_repository/src/models/sensor_settings/sensor_range_settings.dart';

import '../realtime_repository.dart';

abstract class SensoresRepository {
  Future<void> addNewSensorData(Germinador germinador);

  Future<void> deleteSensorData(Germinador germinador);

  Stream<List<Sensores>> sensoresData(String path);

  /// Lecturas del día actual ordenadas por timestamp (para gráficos).
  Stream<List<Sensores>> sensoresDataByDay(String path, {DateTime? day});

  Stream<SensoresStatus> ReadSensoresStatus(String path);
  //Stream<SensoresStatus>sensoresState(String path);
  Future <SensoresStatus>sensoresState(String path);

  Stream<List<SensoresRangeSettings>> ReadSensoresRangeSettings(String path);


  Future<void> updateSensorsData(Germinador germinador);

  /*
  *****************************************************************
  * CRUD OPERATIONS
  * create document into  collection -
  * Insert document into firestore collection
  * read document from collection
  * read collection of  documents
  * update document from collection
  *
  * Delete -- > future implementations.
   */
  //Use a generic collection to everyone
  //Stream<Sensores> createDocument(Sensores firestoreCollection, String path, String collectionPath);
  Future<void> createDocumentIntoCollection(GenericCollection firestoreCollection, String path);
  Stream<GenericCollection> readDocument(String path, String collectionPath);
  Stream<List<GenericCollection>> readCollectionSnapshot(String path, int nroElementos);
  Future<List<GenericCollection>> readCollectionDocuemntWithGet(String path, int nroElementos);
  Future<void> updateDocument(GenericCollection firestoreCollection, String path, String documentID);


  /*
  Search recipe inside Firestore Collection
  * */
  Stream<List<GenericCollection>> searchSimilarities(String recipeName, String collectionName);
  Stream<List<GenericCollection>> searchRecipeWithIDFirestore(String collectionName, String userID, int nroElementos);
}