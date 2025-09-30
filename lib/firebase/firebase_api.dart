// lib/firebase/firebase_api.dart

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseApi {
  static final _firebaseMessaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    await Firebase.initializeApp();
    debugPrint("🔙 Background message: ${message.messageId}");
  }

  static Future<void> initNotifications() async {
    await Firebase.initializeApp();

    // Background
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // iOS permission
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint('🔐 Permission: ${settings.authorizationStatus}');

    // Get token
    final fcmToken = await _firebaseMessaging.getToken();
    debugPrint('📲 FCM Token: $fcmToken');
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fcm_token', fcmToken ?? '');

    String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
    print("📡 APNS Token: $apnsToken");

    // Init local notifications
    await _initLocalNotifications();

    // Foreground notification
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('📥 Foreground: ${message.notification?.title} - ${message.notification?.body}');
      _showNotification(message);
    });

    // Tapped on notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('🚀 Notification tapped: ${message.notification?.title}');
    });
  }

  static Future<void> _initLocalNotifications() async {
  const AndroidInitializationSettings androidInit =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const DarwinInitializationSettings iosInit = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  const InitializationSettings initSettings = InitializationSettings(
    android: androidInit,
    iOS: iosInit,
  );

  await _localNotificationsPlugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) async {
      final payload = response.payload;
      debugPrint("🔔 Notification tapped with payload: $payload");
      // handle your logic here
    },
  );
}


  static Future<void> _showNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'default_channel', // Channel ID
      'Default', // Channel name
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails platformDetails =
    NotificationDetails(android: androidDetails);

    await _localNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      message.notification?.title ?? 'No Title',
      message.notification?.body ?? 'No body',
      platformDetails,
    );
  }
}
