import 'dart:async';

import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:realtime_repository/src/models/sensor_settings/sensor_range_settings.dart';

import '../realtime_repository.dart';

abstract class CRUD_Firestore {
  Future<void> createDocument(Germinador germinador);

  Future<void> readDocument(Germinador germinador);
  Future<void> updateDocument(Germinador germinador);
  Future<void> deleteDocument(Germinador germinador);

  Stream<List<Sensores>> sensoresData(String path);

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

}