import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class FirebaseMsg {
  final msgService = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin localNotificationsPlugin = FlutterLocalNotificationsPlugin();

  static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;


  initFCM() async {
    await msgService.requestPermission();

    var token = await msgService.getToken();

    print('Token: $token');

    FirebaseMessaging.onBackgroundMessage(handleNotification);

    FirebaseMessaging.onMessage.listen(handleNotification);
  }
}


Future<void> handleNotification(RemoteMessage msg) async {

}