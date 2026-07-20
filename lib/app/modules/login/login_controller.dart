import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart'; // Added for GetPlatform
import 'package:device_info_plus/device_info_plus.dart'; // Added for DeviceInfoPlugin

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import '../../data/shared_preferences.dart';
import '../../data/utility.dart';
import 'models/switch_child_info.dart';

class LoginController extends GetxController with StateMixin {
  final userNameController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  @override
  void onInit() {
    change("", status: RxStatus.success());
    super.onInit();
   // getAndStoreFirebaseToken();
  }

  Widget loaderWidget() {
    return obx(
          (state) => const SizedBox(),
      onLoading: Positioned.fill(
        child: ColoredBox(
          color: Colors.black26,
          child: Center(child: Image.asset(
            'assets/images/gif-loader.gif',
            width: 100,
            height: 100,
          )
          ),
        ),
      ),
    );
  }

  // Future<void> getAndStoreFirebaseToken() async {
  //   try {
  //     // Add a longer delay to ensure Firebase is fully initialized
  //     await Future.delayed(const Duration(seconds: 1));
  //
  //     // Try to get token with retry logic
  //     String? token = await _getTokenWithRetry();
  //
  //     if (token != null && token.isNotEmpty) {
  //       await SharedPrefsHelper.setString("FIREBASE_TOKEN", token);
  //       Constants.firebaseToken = token;
  //       debugPrint("✅ Firebase Token Stored: ${token.substring(0, 20)}...");
  //     } else {
  //       debugPrint("❌ Failed to get Firebase token - using device-specific fallback");
  //       // Create a more meaningful fallback token using device info
  //       final fallbackToken = await _createFallbackToken();
  //       await SharedPrefsHelper.setString("FIREBASE_TOKEN", fallbackToken);
  //       Constants.firebaseToken = fallbackToken;
  //       debugPrint("✅ Using fallback token: ${fallbackToken.substring(0, 20)}...");
  //
  //       // Schedule a background retry for later
  //       _scheduleFirebaseTokenRetry();
  //     }
  //   } catch (e) {
  //     debugPrint("❌ Error getting Firebase token: $e");
  //     // Use fallback token to prevent app failure
  //     final fallbackToken = await _createFallbackToken();
  //     await SharedPrefsHelper.setString("FIREBASE_TOKEN", fallbackToken);
  //     Constants.firebaseToken = fallbackToken;
  //     debugPrint("✅ Using fallback token due to error: ${fallbackToken.substring(0, 20)}...");
  //
  //     // Schedule a background retry for later
  //     _scheduleFirebaseTokenRetry();
  //   }
  // }
  //
  // Future<String?> _getTokenWithRetry({int maxRetries = 3}) async {
  //   // Check network connectivity first
  //   final connectivityResult = await Connectivity().checkConnectivity();
  //   if (connectivityResult == ConnectivityResult.none) {
  //     debugPrint("❌ No network connectivity - skipping FCM token request");
  //     return null;
  //   }
  //
  //   for (int i = 0; i < maxRetries; i++) {
  //     try {
  //       debugPrint("🔄 Attempting to get FCM token (attempt ${i + 1}/$maxRetries)");
  //
  //       // Check if Firebase is initialized
  //       if (Firebase.apps.isEmpty) {
  //         debugPrint("❌ Firebase not initialized, skipping token request");
  //         return null;
  //       }
  //
  //       final token = await FirebaseMessaging.instance.getToken();
  //       if (token != null && token.isNotEmpty) {
  //         debugPrint("✅ Successfully got FCM token on attempt ${i + 1}");
  //         return token;
  //       }
  //     } catch (e) {
  //       debugPrint("❌ Attempt ${i + 1} failed: $e");
  //       if (i < maxRetries - 1) {
  //         // Wait before retrying
  //         await Future.delayed(Duration(seconds: (i + 1) * 2));
  //       }
  //     }
  //   }
  //   debugPrint("❌ All FCM token attempts failed");
  //   return null;
  // }
  //
  // Future<String> _createFallbackToken() async {
  //   try {
  //     // Create a unique fallback token based on device info
  //     final deviceInfo = DeviceInfoPlugin();
  //     String deviceId = "UNKNOWN";
  //
  //     if (GetPlatform.isAndroid) {
  //       final androidInfo = await deviceInfo.androidInfo;
  //       deviceId = androidInfo.id;
  //     } else if (GetPlatform.isIOS) {
  //       final iosInfo = await deviceInfo.iosInfo;
  //       deviceId = iosInfo.identifierForVendor ?? "UNKNOWN";
  //     }
  //
  //     // Create a fallback token that's unique per device
  //     final timestamp = DateTime.now().millisecondsSinceEpoch;
  //     return "FALLBACK_${deviceId}_$timestamp";
  //   } catch (e) {
  //     debugPrint("❌ Error creating device-specific fallback: $e");
  //     // Ultimate fallback
  //     final timestamp = DateTime.now().millisecondsSinceEpoch;
  //     return "FALLBACK_UNIVERSAL_$timestamp";
  //   }
  // }
  //
  // void _scheduleFirebaseTokenRetry() {
  //   // Retry getting Firebase token after 30 seconds in background
  //   Future.delayed(const Duration(seconds: 30), () async {
  //     debugPrint("🔄 Background retry for Firebase token...");
  //     try {
  //       final token = await FirebaseMessaging.instance.getToken();
  //       if (token != null && token.isNotEmpty && token != Constants.firebaseToken) {
  //         await SharedPrefsHelper.setString("FIREBASE_TOKEN", token);
  //         Constants.firebaseToken = token;
  //         debugPrint("✅ Background Firebase token update successful: ${token.substring(0, 20)}...");
  //       }
  //     } catch (e) {
  //       debugPrint("❌ Background Firebase token retry failed: $e");
  //     }
  //   });
  // }

  Future<void> fetchLogin(BuildContext context) async {
    change("", status: RxStatus.loading());

    const url = '${Constants.BASE_URL}svclogin';
    final firebaseToken = "TOKENXYZ";

    final requestData = {
      'count': '0',
      'username': userNameController.value.text.toString(),
      'password': passwordController.value.text,
      'student_id': '2615',
      'reg_id': firebaseToken,
    };

    print("Check DATA: $requestData");

    try {
      final data = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      debugPrint("Login Response: $data");

      if (data['status'].toString() == '200') {
        change("", status: RxStatus.success());
        final info = data['info'];


        final childType = info['childType'];

        if (info['role'] == 's') {
          if (childType == 'm') {
            final children = (info['student_code'] as List)
                .map((json) => SwitchChildInfo.fromJson(json))
                .toList();
            await showMultipleChildDialog(
              context: context,
              role: info['role'],
              children: children,
              phoneNo: Constants.phoneNo,
            );
          } else if (childType == 's'){

            Constants.userId = info['id'];
            Constants.userRole = info['role'];
            Constants.profileName = "${info['firstname']} ${info['lastname']}";
            Constants.userRating = info['usr_rating'];
            Constants.classs = info['class'];
            Constants.section = info['section'];
            Constants.phoneNo = userNameController.value.text.toString();

            await storeUserDetails();
            await storeLogin(
                userNameController.value.text.toString(),
                passwordController.value.text);
            await saveDeviceTokenWithUserIdApi(context, Constants.userId);
          }
        } else if(info['role'] == 'd') {

          Constants.userId = info['id'];
          Constants.userRole = info['role'];
          Constants.profileName = "${info['firstname']} ${info['lastname']}";
          Constants.userRating = info['usr_rating'];
          Constants.classs = info['class'];
          Constants.section = info['section'];
          Constants.phoneNo = userNameController.value.text.toString();

          await storeUserDetails();
          await storeLogin(
              userNameController.value.text.toString(),
              passwordController.value.text);
          await saveDeviceTokenWithUserIdApi(context, Constants.userId);
        }
      } else {
        change("", status: RxStatus.success());
        Get.snackbar('Login Failed', data['message'],
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      change("", status: RxStatus.success());
      debugPrint("Login error: $e");
      Get.snackbar('Error', 'Something went wrong. Please try again.',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
  final childList = <SwitchChildInfo>[].obs;
  final isLoading = false.obs;

  Future<void> switchUser(String userId, String regId, String role) async {
    change(null, status: RxStatus.loading());
    isLoading.value = true;

    const String url = '${Constants.BASE_URL}switch_user_check';
    final Map<String, String> requestData = {
      'id': userId,
      'reg_id': regId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      if (response['status'] == '200') {
        final children = response['child_details'] as List;
        final List<SwitchChildInfo> list = children
            .map((e) => SwitchChildInfo.fromJson(e))
            .toList();

        childList.assignAll(list);

        // Set user details from first item
        final firstChild = list.first;
        Constants.profileName = "${firstChild.firstName} ${firstChild.lastName}";
        Constants.userId = firstChild.studentId;
        Constants.userRole = role;
        Constants.userRating = firstChild.userRating;
        Constants.classs = firstChild.classYear;
        Constants.section = firstChild.section;

        change(null, status: RxStatus.success());
        showMultipleChild(role, childList);
      } else if (response['status'] == '206') {
        Get.snackbar("Session Expired", "Please login again.",
            backgroundColor: Colors.red, colorText: Colors.white);
        Get.offAllNamed('/login');
      } else {
        change(null, status: RxStatus.empty());
        Get.snackbar("Error", response['message'] ?? '',
            backgroundColor: Colors.orange, colorText: Colors.white);
      }
    } catch (e) {
      debugPrint("Switch User Error: $e");
      change(null, status: RxStatus.error("Failed to switch user"));
    } finally {
      isLoading.value = false;
    }
  }
  void showMultipleChild(String role, List<SwitchChildInfo> list) {
    final RxString selectedId = ''.obs;
    final RxBool isLoading = false.obs;

    Get.dialog(
      Obx(() => AlertDialog(
        title: const Text("Select Child"),
        content: SizedBox(
          width: double.maxFinite,
          child: isLoading.value
              ? const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 30),
              child: CircularProgressIndicator(),
            ),
          )
              : ListView.builder(
            shrinkWrap: true,
            itemCount: list.length,
            itemBuilder: (context, index) {
              final child = list[index];
              final fullName = "${child.firstName} ${child.lastName}";

              return RadioListTile<String>(
                title: Text(fullName),
                value: child.studentId,
                groupValue: selectedId.value,
                onChanged: (value) async {
                  if (value != null) {
                    selectedId.value = value;
                    isLoading.value = true;

                    await SharedPrefsHelper.setString("student_id", value);

                    Constants.profileName = fullName;
                    Constants.userId = value;
                    Constants.userRole = role;
                    Constants.userRating = child.userRating;
                    Constants.classs = child.classYear;
                    Constants.section = child.section;

                    await storeLogin(
                        SharedPrefsHelper.getString("UID").toString(),
                        SharedPrefsHelper.getString("PWD").toString());

                    await storeUserDetails();

                    await saveDeviceTokenWithUserIdApi(context, Constants.userId);

                    isLoading.value = false;
                    Get.back(); // Close dialog
                  }
                },
              );
            },
          ),
        ),
      )),
      barrierDismissible: false,
    );
  }





  Future<void> showMultipleChildDialog({
    required BuildContext context,
    required String role,
    required List<SwitchChildInfo> children,
    required String phoneNo,
  }) async {
    String? selectedChildName;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Select Child',textAlign: TextAlign.center,
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 22,
                letterSpacing: 1.2,
                fontFamily:'Jua'
            ),),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: children.map((child) {
                final name = '${child.firstName} ${child.lastName}';
                return RadioListTile<String>(
                  title: Text(name,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        letterSpacing: 1.2,
                        fontFamily:'Jua'
                    ),),
                  value: name,
                  groupValue: selectedChildName,
                  onChanged: (value) async {
                    Get.back();
                    change("", status: RxStatus.loading());

                    setState(() => selectedChildName = value);

                    final selected = children.firstWhere(
                          (c) => '${c.firstName} ${c.lastName}' == value,
                    );

                    Constants.profileName = name;
                    Constants.userId = selected.studentId;
                    Constants.userRole = role;
                    Constants.phoneNo = phoneNo;
                    Constants.classs = selected.classYear;
                    Constants.section = selected.section;
                    Constants.userRating = selected.userRating;

                    await storeLogin(userNameController.value.text.toString(), passwordController.value.text);
                    await storeUserDetails();
                    await saveDeviceTokenWithUserIdApi(context, Constants.userId);

                  },
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> storeUserDetails() async {
    await SharedPrefsHelper.setString("PROFILENAME", Constants.profileName);
    await SharedPrefsHelper.setString("USERID", Constants.userId);
    await SharedPrefsHelper.setBool("KEY_ACTIVITY_EXE", true);
    await SharedPrefsHelper.setString("KEY_STUDENT_ID", Constants.userId);
  }

  Future<void> storeLogin(String username, String password) async {
    await SharedPrefsHelper.setString("UID", username);
    await SharedPrefsHelper.setString("PWD", password);
    await SharedPrefsHelper.setString("KEY_STUDENT_ID", Constants.userId);
    await SharedPrefsHelper.setString("KEY_USER_ROLE", Constants.userRole);
    await SharedPrefsHelper.setString("KEY_PROFILE_NAME", Constants.profileName);
    await SharedPrefsHelper.setString("KEY_PHONE_NO", Constants.phoneNo);
    await SharedPrefsHelper.setString("KEY_USER_RATING", Constants.userRating);
    await SharedPrefsHelper.setString("KEY_CLASSS", Constants.classs);
    await SharedPrefsHelper.setString("KEY_SECTION", Constants.section);
    await SharedPrefsHelper.setBool("KEY_ACTIVITY_EXE", true);
   // await subscribeToFcmTopic(Constants.classs, Constants.section);
  }

  // Future<void> subscribeToFcmTopic(String classs, String section) async {
  //   try {
  //     // Add delay to ensure Firebase Installation Service is ready
  //     await Future.delayed(const Duration(seconds: 2));
  //
  //     final util = Utility();
  //     final topic1 = util.filterString('$classs$section');
  //     final topic2 = util.filterString(classs);
  //
  //     debugPrint('Attempting to subscribe to topics: $topic1, $topic2, All');
  //
  //     // Subscribe to topics with individual error handling
  //     await _subscribeToTopicSafely(topic1);
  //     await _subscribeToTopicSafely(topic2);
  //     await _subscribeToTopicSafely("All");
  //
  //     debugPrint('Successfully subscribed to all topics');
  //   } catch (e) {
  //     debugPrint('FCM subscription failed: $e');
  //     // Continue without topic subscription - the app can still function
  //   }
  // }
  //
  // Future<void> _subscribeToTopicSafely(String topic) async {
  //   try {
  //     await FirebaseMessaging.instance.subscribeToTopic(topic);
  //     debugPrint('✅ Subscribed to topic: $topic');
  //   } catch (e) {
  //     debugPrint('❌ Failed to subscribe to topic $topic: $e');
  //     // Don't throw - continue with other topics
  //   }
  // }

  Future<void> saveDeviceTokenWithUserIdApi(BuildContext context, String studentId) async {
    change("", status: RxStatus.loading());

    const url = '${Constants.BASE_URL}update_reg_id';
    final firebaseToken = "TokenX";

    final requestData = {
      'student_id': studentId,
      'reg_id': firebaseToken,
    };

    try {
      final data = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      change("", status: RxStatus.success());

      if (data['status'].toString() == '200') {
        Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar(
          'Error',
          'Try again',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      change("", status: RxStatus.success());
      Get.snackbar(
        'Error',
        'Something went wrong',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      debugPrint('Token API error: $e');
    }
  }

}
