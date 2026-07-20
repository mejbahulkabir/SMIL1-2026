import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import '../../data/logger.dart';
import '../../data/shared_preferences.dart';
import 'model/subject_model.dart';


class SubjectController extends GetxController with StateMixin {
  RxList<SubjectModel> subjectList = <SubjectModel>[].obs;
  RxInt selectedIndex = (-1).obs;

  Future<void> fetchSubjects(BuildContext context) async {
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}live_subject_list';
    final requestData = {
      'student_id': Constants.userId,
    };

    print("Check URL::=> $url");

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );
      AppLog.logPrint("APP LOG::=> $response");

      debugPrint("Subject List Response: $response");

      if (response['status'] == '200') {
        final List subjectsJson = response['message'];
        subjectList.value =
            subjectsJson.map((e) => SubjectModel.fromJson(e)).toList();
        change(null, status: RxStatus.success());
      } else if (response['status'] == '206') {
        // Force logout or redirect logic
        if (context.mounted) {
          Get.snackbar("Session Expired", "Please login again.",
              backgroundColor: Colors.red, colorText: Colors.white);
          await SharedPrefsHelper.remove("USERID");
          Get.offAllNamed('/login');
        }
      } else {
        change(null, status: RxStatus.empty());
        if (context.mounted) {
          Get.snackbar("Error", "No subjects found.",
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      debugPrint("Fetch subject error: $e");
      change(null, status: RxStatus.error("Failed to load subjects."));
    }
  }
}
