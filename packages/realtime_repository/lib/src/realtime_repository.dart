import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';

import 'package:realtime_repository/src/entities/entities.dart';
import 'package:realtime_repository/src/entities/sensor_status/medio_status_entity.dart';
import 'package:realtime_repository/src/models/models.dart';
import 'package:realtime_repository/src/sensores_repository.dart';
import 'package:uuid/uuid.dart';

import '../realtime_repository.dart';

class RtdbSensoresRepository implements SensoresRepository{
  late String path;
  //final germinadorCollection = FirebaseFirestore;

  @override
  Future<void> addNewSensorData(Germinador germinador) {
    // TODO: implement addNewSensorData
    throw UnimplementedError();
  }

  @override
  Future<void> deleteSensorData(Germinador germinador) {
    // TODO: implement deleteSensorData
    throw UnimplementedError();
  }
  Future<void> enviarPeticionLectura(int codigoTarea) async {
    final peticion = {
      "codigoTarea": 1,
      "descripcionTarea": "Rosmery --- ",
      "estadoTarea": "pendiente",
      "timestamp": FieldValue.serverTimestamp(),
    };

    await FirebaseFirestore.instance
        .collection("PeticionesApp")
        .doc("0920919c-36e1-4f18-bf1a-5fab489f9eb2")
        .set(peticion);
  }
  @override
  Stream<List<Sensores>> sensoresData(String path) {
    // Envio de la petición de lectura a Raspberry

    // return fbInstance.add(firestoreCollection.toEntity().toFBDocument());

    //germinadorCollection = FirebaseFirestore.instance.collection(path);
    var germinadorCollection = FirebaseFirestore.instance.collection((path));
    print("datos de la ruta " + path);


    // TODO: implement sensoresData
    switch (path){
      case "medio":{
        return germinadorCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          //print(snapshot.docs.toString());
          return snapshot.docs.map((doc) {
            return MedioModels.fromEntity(MedioEntity.fromSnapshot(doc));
          }).toList();
        });
      }

      case "germinador":{
        return germinadorCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          return snapshot.docs.map((doc) {
            return Germinador.fromEntity(GerminadorEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "plantas":{
        return germinadorCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          return snapshot.docs.map((doc) {
            return Plantas.fromEntity(PlantasEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "tanque":{
      return germinadorCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
      map((snapshot) {
        // print(snapshot.docs.toString());
        return snapshot.docs.map((doc) {
          return Tanque.fromEntity(TanqueEntity.fromSnapshot(doc));
        }).toList();
      });
    }
      default:{
        return germinadorCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          return snapshot.docs.map((doc) {
            return Germinador.fromEntity(GerminadorEntity.fromSnapshot(doc));
          }).toList();
        });
      }
    }
  }

  @override
  Stream<List<Sensores>> sensoresDataByDay(String path, {DateTime? day}) {
    final targetDay = day ?? DateTime.now();
    final startOfDay = DateTime(targetDay.year, targetDay.month, targetDay.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    final collection = FirebaseFirestore.instance.collection(path);

    final query = collection
        .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('timestamp', isLessThan: Timestamp.fromDate(endOfDay))
        .orderBy('timestamp');

    switch (path) {
      case 'plantas':
        return query.snapshots().map((snapshot) {
          return snapshot.docs
              .map((doc) => Plantas.fromEntity(PlantasEntity.fromSnapshot(doc)))
              .toList();
        });
      case 'tanque':
        return query.snapshots().map((snapshot) {
          return snapshot.docs
              .map((doc) => Tanque.fromEntity(TanqueEntity.fromSnapshot(doc)))
              .toList();
        });
      case 'medio':
        return query.snapshots().map((snapshot) {
          return snapshot.docs
              .map((doc) => MedioModels.fromEntity(MedioEntity.fromSnapshot(doc)))
              .toList();
        });
      case 'germinador':
        return query.snapshots().map((snapshot) {
          return snapshot.docs
              .map((doc) =>
                  Germinador.fromEntity(GerminadorEntity.fromSnapshot(doc)))
              .toList();
        });
      default:
        return query.snapshots().map((snapshot) {
          return snapshot.docs
              .map((doc) =>
                  Germinador.fromEntity(GerminadorEntity.fromSnapshot(doc)))
              .toList();
        });
    }
  }

  @override
  Future<void> updateSensorsData(Germinador germinador) {
    // TODO: implement updateSensorsData
    throw UnimplementedError();
  }

  @override
  Stream<SensoresStatus> ReadSensoresStatus(String path) {
    //germinadorCollection = FirebaseFirestore.instance.collection(path);
    var germinadorCollection = FirebaseFirestore.instance.collection(("Sensores")).doc(path);
    print(path);
    print("Ejecuta esto en ReadSensoresStatus");
    // TODO: implement ReadSensoresStatus
    switch (path){
      case "medio":{
        return germinadorCollection.snapshots().
        map((snapshot) {
            return MedioStatus.fromEntity(MedioStatusEntity.fromSnapshot(snapshot));
          });
      }

      case "germinador":{
        return germinadorCollection.snapshots().
        map((snapshot) {
            return GerminadorStatus.fromEntity(GerminadorStatusEntity.fromSnapshot(snapshot));
          });

      }
      case "plantas":{
        return germinadorCollection.snapshots().
        map((snapshot) {
            return PlantasStatus.fromEntity(PlantasStatusEntity.fromSnapshot(snapshot));
          });
      }
      case "tanque":{
        return germinadorCollection.snapshots().
        map((snapshot) {
            return TanqueStatus.fromEntity(TanqueStatusEntity.fromSnapshot(snapshot));
          });
      }
      case "hidroponico":{
        return germinadorCollection.snapshots().
        map((snapshot) {
          return HidroponicStatus.fromEntity(HydroponicStatusEntity.fromSnapshot(snapshot));
        });

      }
      default:{
        return germinadorCollection.snapshots().
        map((snapshot) {
            return GerminadorStatus.fromEntity(GerminadorStatusEntity.fromSnapshot(snapshot));
        });
      }
    }
  }
  @override
  Future<SensoresStatus> sensoresState(String path)  async {
    // TODO: implement sensoresState
    //germinadorCollection = FirebaseFirestore.instance.collection(path);
    var germinadorCollection = FirebaseFirestore.instance.collection(
        ("Sensores")).doc(path);
    print("Path del query");
    print(path);

    // TODO: implement sensoresState
    switch (path) {
      case "germinador":
        {
          var data;
          print("Sensores status ejecuta esto satisfactoriamente");
          await germinadorCollection.get().then(
                (DocumentSnapshot doc) {
              data = GerminadorStatus.fromEntity(
                  GerminadorStatusEntity.fromSnapshot(doc));
            },
            onError: (e) => print("Error getting document: $e"),
          );
          return (data);
        }
        
      case "plantas":
        {
          var data;
          print("Sensores status ejecuta esto satisfactoriamente");
          await germinadorCollection.get().then(
                (DocumentSnapshot doc) {
              data = PlantasStatus.fromEntity(
                  PlantasStatusEntity.fromSnapshot(doc));
            },
            onError: (e) => print("Error getting document: $e"),
          );
          return (data);
        }
        
      case "medio":
        {
          var data;
          await germinadorCollection.get().then(
                (DocumentSnapshot doc) {
              data =
                  MedioStatus.fromEntity(MedioStatusEntity.fromSnapshot(doc));
            },
            onError: (e) => print("Error getting document: $e"),
          );
          return (data);
        }
        
      case "tanque":
        {
          var data;
          await germinadorCollection.get().then(
                (DocumentSnapshot doc) {
              data =
                  TanqueStatus.fromEntity(TanqueStatusEntity.fromSnapshot(doc));
            },
            onError: (e) => print("Error getting document: $e"),
          );
          return (data);
        }
        
      case "hidroponico":
        {
          var data;
          await germinadorCollection.get().then(
                (DocumentSnapshot doc) {
              data = HidroponicStatus.fromEntity(
                  HydroponicStatusEntity.fromSnapshot(doc));
            },
            onError: (e) => print("Error getting document: $e"),
          );
          return (data);
        }
        
      default:
        {
          var data;
          print("Ejecuta esto*************");
          germinadorCollection.get().then(
                  (DocumentSnapshot documentSnapshot) {
                if (documentSnapshot.exists) {
                  return GerminadorStatus.fromEntity(
                      GerminadorStatusEntity.fromSnapshot(documentSnapshot));
                }
                else {
                  print("Error");
                }
              });
          return data;
        }
    }
  }

  @override
  Stream<List<SensoresRangeSettings>> ReadSensoresRangeSettings(String path) {

    var germinadorCollection = FirebaseFirestore.instance.collection((path));
    print(path);
    // TODO: implement SensoresRangeSettings
    return germinadorCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
    map((snapshot) {
      //print(snapshot.docs.toString());
      return snapshot.docs.map((doc) {
        return SensoresRangeSettings.fromEntity(SensoresRangeSettingsEntity.fromSnapshot(doc));
      }).toList();
    });
  }


  @override
  Stream<GenericCollection> readDocument(String path, String collectionPath) {
    // TODO: implement readDocument

    try{
      var firestoreCollection = FirebaseFirestore.instance.collection(collectionPath).doc(path);
      switch(collectionPath){
        case "Sensores": {
          switch (path){
            case "germinador":{
              return firestoreCollection.snapshots().
              map((snapshot) {
                return GerminadorStatus.fromEntity(GerminadorStatusEntity.fromSnapshot(snapshot));
              });

            }
            case "hidroponico":{
              return firestoreCollection.snapshots().
              map((snapshot) {
                return HidroponicStatus.fromEntity(HydroponicStatusEntity.fromSnapshot(snapshot));
              });

            }
            default:{
              return firestoreCollection.snapshots().
              map((snapshot) {
                return HidroponicStatus.fromEntity(HydroponicStatusEntity.fromSnapshot(snapshot));
              });
            }
          }

        }
        case "Actuadores": {
          return firestoreCollection.snapshots().map((snapshot) {
            return EstadoActuadoresCollection.fromEntity(
              EstadoActuadoresEntity.fromSnapshot(snapshot),
            );
          });
        }
        case "Arduino": {
          
        }
        case "Users":{

          return firestoreCollection.snapshots().
          map((snapshot) {
            return Usuario.fromEntity(UsuarioEntity.fromSnapshot(snapshot));
          });

        }
      }

      throw UnimplementedError();
    } catch (e, stackTrace) {
      print('Exception: $e');
      print('Stack Trace: $stackTrace');
      // Handle the exception or log it for debugging
      throw Exception('Data is null');
    }

  }

  @override
  Stream<List<GenericCollection>> readCollectionSnapshot(String path, int nroElementos) {

    var firestoreCollection = FirebaseFirestore.instance.collection((path));
    // print(path);
    // print("DEsde el repo");
    // TODO: implement readCollection
    switch (path){
      case "medio":{
        return firestoreCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          //print(snapshot.docs.toString());
          return snapshot.docs.map((doc) {
            return MedioModels.fromEntity(MedioEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "tanque":{
        return firestoreCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          //print(snapshot.docs.toString());
          return snapshot.docs.map((doc) {
            return Tanque.fromEntity(TanqueEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "plantas":{
        return firestoreCollection.orderBy('timestamp',descending: true).limit(nroElementos).snapshots().
        map((snapshot) {
          return snapshot.docs.map((doc) {
            return Plantas.fromEntity(PlantasEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "germinador":{
        return firestoreCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          //print(snapshot.docs.toString());
          return snapshot.docs.map((doc) {
            return Germinador.fromEntity(GerminadorEntity.fromSnapshot(doc));
          }).toList();
        });
      }

      case "ConfiguracionSistema":{
        return firestoreCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          //print(snapshot.docs.toString());
          return snapshot.docs.map((doc) {

            // print(doc.data());
            return SensoresRangeSettings.fromEntity(SensoresRangeSettingsEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "SolucionNutritiva":{
        return firestoreCollection.orderBy('timeStamp',descending: true).limit(1).snapshots().
        map((snapshot) {

          print(snapshot.docs.toString());
          return snapshot.docs.map((doc) {
            print(doc.data());
            return NutrientSolutionCollection.fromEntity(NutrientSolutionEntity.fromSnapshot(doc));
          }).toList();
        });
      }

      case "Recetas":{
        return firestoreCollection.orderBy('timestamp',descending: true).limit(nroElementos).snapshots().
        map((snapshot) {
          //print(snapshot.docs.toString());
          return snapshot.docs.map((doc) {
            print(doc.data());
            return Receta.fromEntity(RecetaEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "menuSemanal_des":
      case "menuSemanal_alm":
      case "menuSemanal_mer":
      case "menuSemanal_cena":{
        var firestoreCollection = FirebaseFirestore.instance.collection(("Recetas"));
        var cat = "";
        if(path =="menuSemanal_des"){
          cat = "desayuno";
        }else if(path =="menuSemanal_alm"){
          cat = "almuerzo";
        }
        else if(path =="menuSemanal_mer"){
          cat = "merienda";
        }
        else if(path =="menuSemanal_cena"){
          cat = "cena";
        }
        return firestoreCollection
            .where('categoria', isEqualTo: cat)
            .orderBy('vitaminaD', descending: true)
            .limit(nroElementos)
            .snapshots()
            .map((querySnapshot) {
          final alimentos = querySnapshot.docs.map((doc) {
            print(doc.data());
            return Receta.fromEntity(RecetaEntity.fromSnapshot(doc));
          }).toList();
          return alimentos;
        });

      }

      default:{
        return firestoreCollection.orderBy('timestamp',descending: true).limit(1).snapshots().
        map((snapshot) {
          return snapshot.docs.map((doc) {
            return MedioModels.fromEntity(MedioEntity.fromSnapshot(doc));
          }).toList();
        });
      }
    }
    throw UnimplementedError();
  }

  @override
  Future<void> updateDocument(GenericCollection firestoreCollection, String path, String documentID) {
    var fbInstance = FirebaseFirestore.instance.collection((path));
    //var crudCollection = firestoreCollection as SensoresRangeSettings;
    if(path == "Users"){
      return fbInstance.doc(documentID).set((firestoreCollection as Usuario).toEntity().toDocument());
    }
    if(path == "Recetas"){
      print("Impresión desde el repositorio");
      print(firestoreCollection.toString());
      return fbInstance.doc(documentID).set((firestoreCollection as Receta).toEntity().toFBDocument());
    }
    if(path == "Receta"){
      print("Impresión desde el repositorio");
      print(firestoreCollection.toString());
      return fbInstance.doc(documentID).set((firestoreCollection as Receta).toEntity().toFBDocument());
    }
    if(path == "RegistroConsumo"){
      return fbInstance.doc(documentID).set((firestoreCollection as RegistroConsumo).toEntity().toDocument());
    }
    if(path == "RangoSensores"){
      return fbInstance.doc("ghP2vZKm0UzpZJsSjPPK").update((firestoreCollection as SensoresRangeSettings).toEntity().toFBDocument());
      // return fbInstance.add(firestoreCollection.toEntity().toFBDocument());
    }
    return fbInstance.doc("ghP2vZKm0UzpZJsSjPPK").update((firestoreCollection as SensoresRangeSettings).toEntity().toFBDocument());
    // return fbInstance.add(firestoreCollection.toEntity().toFBDocument());
  }


  @override
  Future<void> createDocumentIntoCollection(GenericCollection firestoreCollection, String path) {
    // TODO: implement createDocumentIntoCollection
    var fbInstance = FirebaseFirestore.instance.collection(path);
    var crudCollection = firestoreCollection as NutrientSolutionCollection;
    // return fbInstance.add(firestoreCollection.toEntity().toFBDocument());
    return fbInstance.add((firestoreCollection.copyWith(timestamp: Timestamp.now())).toEntity().toFBDocument());


  }



  @override
  Future<List<GenericCollection>> readCollectionDocuemntWithGet(String path, int nroElementos) {
    // TODO: implement readCollectionDocuemntWithGet

    var firestoreCollection = FirebaseFirestore.instance.collection((path));

    // TODO: implement readCollection
    switch (path){

      case "Recetas":{
        return firestoreCollection
            .limit(nroElementos)
            .get()
            .then((querySnapshot) {
          final alimentos = querySnapshot.docs.map((doc) {
            print(doc.data());
            return Receta.fromEntity(RecetaEntity.fromSnapshot(doc));
          }).toList();
          return alimentos;
        });
      }
      case "menuSemanal_des":
      case "menuSemanal_alm":
      case "menuSemanal_mer":
      case "menuSemanal_cena":{
        var firestoreCollection = FirebaseFirestore.instance.collection(("Recetas"));
        var cat = "";
        if(path =="menuSemanal_des"){
          cat = "desayuno";
        }else if(path =="menuSemanal_alm"){
          cat = "almuerzo";
        }
        else if(path =="menuSemanal_mer"){
          cat = "merienda";
        }
        else if(path =="menuSemanal_cena"){
          cat = "cena";
        }
        return firestoreCollection
            .where('categoria', isEqualTo: cat)
            .orderBy('vitaminaD', descending: true)
            .limit(nroElementos)
            .get()
            .then((querySnapshot) {
          final alimentos = querySnapshot.docs.map((doc) {
            print(doc.data());
            return Receta.fromEntity(RecetaEntity.fromSnapshot(doc));
          }).toList();
          return alimentos;
        });

      }

      default:{
        return firestoreCollection
            .where('categoria', isEqualTo: "desayuno")
            .orderBy('vitaminaD', descending: true)
            .limit(nroElementos)
            .get()
            .then((querySnapshot) {
          final alimentos = querySnapshot.docs.map((doc) {
            print(doc.data());
            return Receta.fromEntity(RecetaEntity.fromSnapshot(doc));
          }).toList();
          return alimentos;
        });
      }
    }
  }

  Stream<List<GenericCollection>> searchSimilarities(String recipeName, String collectionName) {
    final firestoreCollection = FirebaseFirestore.instance.collection(collectionName);
    switch (collectionName){
      case "Recetas":{
        return firestoreCollection.snapshots().map((querySnapshot) {
          final recetas = querySnapshot.docs.map((doc) {
            final recetaEntity = RecetaEntity.fromSnapshot(doc);
            return Receta.fromEntity(recetaEntity);
          }).toList();
          print("************** impresi´´on desde el repositorio *********+");
          print(recetas.length);
          return recetas;
        });
      }
      case "Alimentos": {
        return firestoreCollection.snapshots().map((querySnapshot) {
          final alimento = querySnapshot.docs.map((doc) {
            final alimentoEntity = AlimentosEntity.fromSnapshot(doc);
            return Alimentos.fromEntity(alimentoEntity);
          }).toList();
          print("************** impresi´´on desde el repositorio *********+");
          print(alimento.length);
          return alimento;
        });
      }
      default:{
        return firestoreCollection.snapshots().map((querySnapshot) {
          final recetas = querySnapshot.docs.map((doc) {
            final recetaEntity = RecetaEntity.fromSnapshot(doc);
            return Receta.fromEntity(recetaEntity);
          }).toList();
          print("************** impresi´´on desde el repositorio *********+");
          print(recetas.length);
          return recetas;
        });
      }
    }

  }

  @override
  Stream<List<GenericCollection>> searchRecipeWithIDFirestore(String collectionName, String userID, int nroElementos) {
    // TODO: implement SearchRecipeWithIDFirestore
    var firestoreCollection = FirebaseFirestore.instance.collection((collectionName));
    switch (collectionName){
      case "Recetas":{
        return firestoreCollection
            .where('userID', isEqualTo: userID)
            .orderBy('timestamp', descending: true)
            .limit(nroElementos)
            .snapshots()
            .map((snapshot) {
          return snapshot.docs.map((doc) {
            return Receta.fromEntity(RecetaEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "RegistroConsumo":{

        final DateTime now = DateTime.now();
        final DateTime inicioDelDia = DateTime(now.year, now.month, now.day);
        final DateTime finDelDia = inicioDelDia.add(Duration(days: 1));
        print("]****************** impresion desde el repo");
        print(inicioDelDia);
        print(finDelDia);
        print(userID);
        return firestoreCollection
            .where('timestamp', isGreaterThanOrEqualTo: inicioDelDia, isLessThan: finDelDia)
            .where('userID', isEqualTo: userID) // Filtrar por el ID del usuario
            .orderBy('timestamp', descending: true)
            .snapshots()
            .map((snapshot) {
          return snapshot.docs.map((doc) {
            return RegistroConsumo.fromEntity(RegistroConsumoEntity.fromSnapshot(doc));
          }).toList();
        });
      }
      case "RegistroConsumoxDias": {
        var firestoreCollection = FirebaseFirestore.instance.collection(("RegistroConsumo"));
        final DateTime now = DateTime.now();
        final DateTime inicioDelDiaActual = DateTime(now.year, now.month, now.day);
        final DateTime xDiasAtras = inicioDelDiaActual.subtract(Duration(days: nroElementos)); // Reemplaza 'x' por el número de días que desees retroceder

        return firestoreCollection
            .where('timestamp', isGreaterThanOrEqualTo: xDiasAtras)
            .where('userID', isEqualTo: userID) // Filtrar por el ID del usuario
            .orderBy('timestamp', descending: true)
            .snapshots()
            .map((snapshot) {
          return snapshot.docs.map((doc) {
            return RegistroConsumo.fromEntity(RegistroConsumoEntity.fromSnapshot(doc));
          }).toList();
        });
      }

      default:{
        return firestoreCollection.snapshots().map((querySnapshot) {
          final recetas = querySnapshot.docs.map((doc) {
            final recetaEntity = RecetaEntity.fromSnapshot(doc);
            return Receta.fromEntity(recetaEntity);
          }).toList();
          return recetas;
        });
      }
    }

  }


}
