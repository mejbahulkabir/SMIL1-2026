// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:dio/dio.dart';
// import '../../data/api_repo.dart';
// import '../../data/constant.dart';
// import 'notification_info.dart';
// class NotificationController extends GetxController with StateMixin {
//   RxList<NotificationInfo> notificationList = <NotificationInfo>[].obs;
//   RxBool isLoading = false.obs;
//
//   Future<void> fetchNotificationDetails(BuildContext context) async {
//     isLoading.value = true;
//
//     const url = '${Constants.BASE_URL}notification_details/';
//     final requestData = {
//       'student_id': Constants.userId,
//     };
//
//     try {
//       final response = await ApiService.postRequest(
//         url: url,
//         data: requestData,
//         isFormUrlEncoded: true,
//       );
//       isLoading.value = false;
//       debugPrint("Notification Response: $response");
//
//       if (response['status'] == '200') {
//         final List<String> notificationTypes = [];
//         final List<dynamic> notificationArray = response['notification_count'] ?? [];
//
//         for (var item in notificationArray) {
//           notificationTypes.add(item['notification_type'].toString().trim());
//         }
//
//         final Map<String, int> frequency = {};
//         for (var type in notificationTypes) {
//           frequency[type] = (frequency[type] ?? 0) + 1;
//         }
//
//         notificationList.value = frequency.entries
//             .map((entry) => NotificationInfo(name: entry.key, count: entry.value.toString()))
//             .toList();
//
//         change(null, status: RxStatus.success());
//       } else if (response['status'] == '206') {
//         if (context.mounted) {
//           Get.snackbar("Session Expired", "Please login again.",
//               backgroundColor: Colors.red, colorText: Colors.white);
//           Get.offAllNamed('/login');
//         }
//       } else {
//         change(null, status: RxStatus.empty());
//         if (context.mounted) {
//           Get.snackbar("Error", response['message'] ?? 'Unknown error',
//               backgroundColor: Colors.orange, colorText: Colors.white);
//         }
//       }
//     } catch (e) {
//       isLoading.value = false;
//       debugPrint("Notification Fetch Error: $e");
//       change(null, status: RxStatus.error("Failed to load notifications"));
//       if (context.mounted) {
//         Get.snackbar("Error", e.toString(),
//             backgroundColor: Colors.red, colorText: Colors.white);
//       }
//     }
//   }
// }
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationController extends GetxController {
  var notifications = <RemoteMessage>[].obs;
  var subscribedTopics = <String>[].obs;

  void addNotification(RemoteMessage message) {
    notifications.insert(0, message);
  }

  Future<void> subscribeToTopic(String topic) async {
    await FirebaseMessaging.instance.subscribeToTopic(topic);
    subscribedTopics.add(topic);
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    await FirebaseMessaging.instance.unsubscribeFromTopic(topic);
    subscribedTopics.remove(topic);
  }
}
