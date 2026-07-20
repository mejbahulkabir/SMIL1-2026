import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import 'model/attendance_info.dart';

class AttendanceController extends GetxController {
  RxBool isLoading = false.obs;
  RxList<AttendanceInfo> attendanceList = <AttendanceInfo>[].obs;

  // New fields for current month and attendance count
  Rx<DateTime> currentMonth = DateTime.now().obs;
  RxInt presentCount = 0.obs;
  RxInt absentCount = 0.obs;

  void changeMonth(DateTime newMonth) {
    currentMonth.value = newMonth;
    calculateMonthlyAttendance(); // Recalculate counts when month changes
  }

  void calculateMonthlyAttendance() {
    final month = currentMonth.value.month;
    final year = currentMonth.value.year;

    final filteredList = attendanceList.where((attendance) {
      final date = DateTime.tryParse(attendance.date);
      return date != null &&
          date.month == month &&
          date.year == year;
    }).toList();

    presentCount.value =
        filteredList.where((e) => e.status.toLowerCase() == 'p').length;
    absentCount.value =
        filteredList.where((e) => e.status.toLowerCase() == 'a').length;
  }

  Future<void> fetchAttendance() async {
    isLoading.value = true;
    const url = '${Constants.BASE_URL}get_student_attendence';
    final data = {
      'student_id': Constants.userId,
      'notification_type': 'attendance',
    };

    try {
      final response = await ApiService.postRequest(
          url: url, data: data, isFormUrlEncoded: true);

      if (response['status'] == '200') {
        final List<dynamic> jsonList = response['attendence_details'];
        attendanceList.value =
            jsonList.map((e) => AttendanceInfo.fromJson(e)).toList();
        print("Show ATTENDANCE LIST::=> ${attendanceList.value}");
        calculateMonthlyAttendance(); // 👈 after data is loaded
      } else {
        Get.snackbar("Error", response['message'],
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch attendance");
    } finally {
      isLoading.value = false;
    }
  }
}

