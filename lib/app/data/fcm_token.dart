import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smil_flutter/app/data/shared_preferences.dart';

Future<void> getAndStoreFirebaseToken() async {
  try {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission (for iOS)
    await messaging.requestPermission();

    // Get token
    String? token = await messaging.getToken();

    if (token != null) {
      await SharedPrefsHelper.setString("FIREBASE_TOKEN", token);
      print("Firebase Token Saved: $token");
    } else {
      print("Failed to get Firebase token");
    }
  } catch (e) {
    print("Error getting Firebase token: $e");
    // Don't throw the error - let the app continue without FCM
  }
}
