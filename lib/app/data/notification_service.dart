import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

class NotificationService {
  static final _firebaseMessaging = FirebaseMessaging.instance;
  static final _localNotifications = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    try {
      await _firebaseMessaging.requestPermission();

      const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosInit = DarwinInitializationSettings();
      const initSettings = InitializationSettings(android: androidInit, iOS: iosInit);

      await _localNotifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: (NotificationResponse response) {
          if (response.payload != null) {
            _handleNotificationClick(response.payload!);
          }
        },
      );
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        _showNotification(message);
      });

      final initialMessage = await _firebaseMessaging.getInitialMessage();
      if (initialMessage != null) {
        final route = initialMessage.data['route'] ?? '/notificationPage';
        Future.delayed(const Duration(milliseconds: 500), () {
          _handleNotificationClick(route);
        });
      }

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        final clickAction = message.notification?.android?.clickAction;
        if (clickAction == "NOTIFICATIONACTIVITY") {
          _handleNotificationClick("/notificationPage");
        }
      });
    } catch (e) {
      print("Error initializing notifications: $e");
      // Continue without notifications rather than crash
    }
  }

  static void _handleNotificationClick(String route) {
    Get.toNamed(route);
  }

  static void _showNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null && android != null) {
      await _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'default_channel',
            'Default',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        payload: "/notificationPage",
      );
    }
  }

  static Future<String?> getFcmToken() async {
    try {
      return await _firebaseMessaging.getToken();
    } catch (e) {
      print("Error getting FCM token: $e");
      return null;
    }
  }
  static Future<void> printFcmToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      print("🔑 FCM Token: $token");
    } catch (e) {
      print("Error printing FCM token: $e");
    }
  }

}
