import 'package:firebase_messaging/firebase_messaging.dart';

class FCMListener {
  /// Listen for incoming messages (when app is in foreground)
  void listenToMessages(Function(String) onMessageReceived) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Foreground Message: ${message.notification?.title} - ${message.notification?.body}");
      onMessageReceived("Notification: ${message.notification?.title}\n${message.notification?.body}");
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("Message opened from notification: ${message.notification?.title} - ${message.notification?.body}");
    });
  }

  /// Background message handler (Required for Firebase)
  static Future<void> backgroundMessageHandler(RemoteMessage message) async {
    print("Background Message: ${message.notification?.title} - ${message.notification?.body}");
  }
}
