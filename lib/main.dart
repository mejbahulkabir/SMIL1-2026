import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/data/shared_preferences.dart';
import 'package:smil_flutter/app/modules/profile/profile_binding.dart';
import 'package:smil_flutter/app/modules/profile/profile_view.dart';
import 'app/data/notification_service.dart';
import 'app/modules/assignment/assignment_view.dart';
import 'app/modules/login/login_view.dart';
import 'app/modules/login/login_binding.dart';
import 'app/modules/dashboard/dashboard_view.dart';
import 'app/modules/dashboard/dashboard_binding.dart';
import 'app/modules/notification/notification_page.dart';
import 'app/modules/online_support/online_support_view.dart';
import 'app/modules/splash_screen/splash.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FlutterDownloader.initialize(debug: false);

  if(Platform.isAndroid){
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  // Initialize SharedPreferences first (doesn't depend on Firebase)

  try {
    await SharedPrefsHelper.init();
    print("✅ SharedPreferences initialized successfully");
  } catch (e) {
    print("❌ SharedPreferences initialization error: $e");
  }

  // Initialize Firebase with better error handling
  bool firebaseInitialized = false;
  try {
    print("🔄 Initializing Firebase...");
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await NotificationService.init();

    // Wait a bit for Firebase Installation Service to initialize
    await Future.delayed(const Duration(seconds: 2));

    print("✅ Firebase initialized successfully");
    firebaseInitialized = true;
    // String? token = await FirebaseMessaging.instance.getToken();
    // print("🔥 FCM Token: $token");

  } catch (e) {
    print("❌ Firebase initialization error: $e");
    print("⚠️  App will continue without Firebase services");
    firebaseInitialized = false;
  }



  try {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  } catch (e) {
    print("❌ Screen orientation error: $e");
  }

  runApp(const SmiSchoolApp());
}

class SmiSchoolApp extends StatelessWidget {
  const SmiSchoolApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sudhir Memorial Institute',
      initialRoute: '/splash',
      getPages: [
        GetPage(
          name: '/splash',
          page: () => const SplashScreen(),
          transition: Transition.fadeIn,
        ),
        GetPage(
          name: '/login',
          page: () => LoginView(),
          binding: LoginBinding(),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
          name: '/dashboard',
          page: () => DashboardView(),
          binding: DashboardBinding(),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
          name: '/profile',
          page: () => ProfileView(),
          binding: ProfileBinding(),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
          name: '/assignment',
          page: () => AssignmentView(),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
          name: '/online-support',
          page: () => OnlineSupportView(),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
          name: '/notificationPage',
          page: () => NotificationPage(),
          transition: Transition.rightToLeftWithFade,
        ),
      ],
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'Roboto',
      ),
    );
  }
}
