import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> handleBackgroundMessage(RemoteMessage message) async {
  print('Title: ${message.notification?.title}');
  print('Body: ${message.notification?.body}');
  print('Payload: ${message.data}');
}

class FirebaseApi {
  final _firebaseMessaging = FirebaseMessaging.instance;

  /*void initialize(){
    _firebaseMessaging.getToken().then((token) {
      print('tokennnnnn: $token');
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message){
      print('Title: ${message.notification?.title}');
      print('Body: ${message.notification?.body}');
      print('Payload: ${message.data}');
    });
  }*/

  Future<void> initNotifications() async {
    await _firebaseMessaging.requestPermission();
    final token = await _firebaseMessaging.getToken();
    print('tokennnnnn: $token');
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  }
}