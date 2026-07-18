import 'package:firebase_messaging/firebase_messaging.dart';

class FcmUtils {
  static Future<void> initialize() async {
    await FirebaseMessaging.instance.requestPermission(
      sound: true,
      criticalAlert: true,
      announcement: true,
      alert: true,
    );

    //Handle Notification

    //Foreground - App is visible and runnning
    //Background - App is running, but not visible
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print(message.notification?.title);
      print(message.notification?.body);
      print(message.data);

      if (message.data['route'] != null){
        //Navigate to the specific route 
      }
    });

    //Terminated - Dead not in BG and FG
    FirebaseMessaging.onBackgroundMessage(_handleBackGroundNotification);
  }

  //sent to backend when log in
  static Future<String?> getFcmToken() async {
    return FirebaseMessaging.instance.getToken();
  }

  static void onRefreshToken(){
    FirebaseMessaging.instance.onTokenRefresh.listen((String? newToken){
      //TODO: Send to backend api
    });
  }
}

Future<void> _handleBackGroundNotification(RemoteMessage message) async {
  //Do whatever you want
}
