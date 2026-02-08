import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realtime_repository/src/entities/app_request/peticiones_app_entity.dart';

abstract class CensarDatosRepository {
  Future<void> saveCensarDatos(PeticionesAppEntity censarDatos);
}

class FirebaseCensarDatosRepository implements CensarDatosRepository {
  final FirebaseFirestore _firestore;
  FirebaseCensarDatosRepository(this._firestore);

  @override
  Future<void> saveCensarDatos(PeticionesAppEntity censarDatos) async {
    await _firestore.collection('PeticionesApp').doc(censarDatos.id).set(censarDatos.toMap());
  }
}