import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import '../../data/logger.dart';
import '../../data/shared_preferences.dart';
import 'model/chapter_model.dart';


class ChapterController extends GetxController with StateMixin {
  RxList<ChapterModel> chapterList = <ChapterModel>[].obs;
  RxInt selectedIndex = (-1).obs;

  Future<void> fetchChapters(BuildContext context) async {
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}live_chpter_list';
    final requestData = {
      'student_id': Constants.userId,
      'subject_id': Constants.subjectId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      debugPrint("Chapter List Response: $response");

      if (response['status'] == '200') {
        final List chaptersJson = response['message'];
        chapterList.value = chaptersJson
            .map((chapterJson) => ChapterModel.fromJson(chapterJson))
            .toList();

        change(null, status: RxStatus.success());
      } else if (response['status'] == '206') {
        // Handle force logout
        if (context.mounted) {
          Get.snackbar("Session Expired", "Please login again.",
              backgroundColor: Colors.red, colorText: Colors.white);
          Get.offAllNamed('/login');
        }
      } else {
        change(null, status: RxStatus.empty());
        if (context.mounted) {
          Get.snackbar("No Chapters", "No chapters found.",
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      debugPrint("Fetch chapter error: $e");
      change(null, status: RxStatus.error("Failed to load chapters"));
    }
  }
}
