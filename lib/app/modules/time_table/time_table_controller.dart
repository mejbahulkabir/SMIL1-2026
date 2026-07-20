import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../data/constant.dart';
import 'model/time_info_model.dart';

class TimeTableController extends GetxController {
  var isLoading = false.obs;
  var timeList = <TimeInfo>[].obs;
  var isSaturday = false.obs;

  Future<void> fetchTimeTable() async {
    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('${Constants.BASE_URL}get_timetable'),
        body: {'id': '${Constants.userId}'}, // Replace with actual user ID logic
      );

      final jsonData = json.decode(response.body);
      if (jsonData['status'] == '200') {
        timeList.clear();

        bool isDayStatusTrue = jsonData['day_status'] == 'true';
        isSaturday.value = !isDayStatusTrue;

        List data = jsonData['timetable_details'];
        timeList.addAll(data.map((e) => TimeInfo.fromJson(e)).toList());
      } else {
        Get.snackbar("Error", jsonData['message']);
      }
    } catch (e) {
      Get.snackbar("Exception", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
