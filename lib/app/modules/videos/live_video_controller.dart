import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import 'model/live_video_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;


class LiveVideoController extends GetxController with StateMixin {
  var liveVideoList = <LiveVideo>[].obs;
 final duration=''.obs;

  Future<String?> getYoutubeVideoDuration(String videoId, String apiKey) async {
    final url =
        'https://www.googleapis.com/youtube/v3/videos?part=contentDetails&id=$videoId&key=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        duration.value = jsonData['items'][0]['contentDetails']['duration'];

        print("Call::=> ${duration.value}");
        // Parse ISO 8601 duration (e.g. PT1H2M10S) into readable format
        return parseDuration(duration.value);
      }
    } catch (e) {
      debugPrint("Error fetching video duration: $e");
    }
    return null;
  }

  String parseDuration(String isoDuration) {
    final regex = RegExp(r'PT(\d+H)?(\d+M)?(\d+S)?');
    final match = regex.firstMatch(isoDuration);

    if (match == null) return "0:00";

    final hours = match.group(1)?.replaceAll('H', '') ?? '0';
    final minutes = match.group(2)?.replaceAll('M', '') ?? '0';
    final seconds = match.group(3)?.replaceAll('S', '') ?? '0';

    final h = int.parse(hours);
    final m = int.parse(minutes);
    final s = int.parse(seconds);

    if (h > 0) {
      return "$h:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
    } else {
      return "$m:${s.toString().padLeft(2, '0')}";
    }
  }


  Future<void> fetchLiveVideos(BuildContext context) async {
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}video_list';
    final requestData = {
      'student_id': Constants.userId,
      'chapter_id': Constants.chapterId,
      'subject_id': Constants.subjectId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      if (response['status'] == '200') {
        final List data = response['message'];
        liveVideoList.value =
            data.map((e) => LiveVideo.fromJson(e)).toList();
        change(null, status: RxStatus.success());
      } else if (response['status'] == '206') {
        if (context.mounted) {
          Get.snackbar("Session Expired", "Please login again.",
              backgroundColor: Colors.red, colorText: Colors.white);
          Get.offAllNamed('/login');
        }
      } else {
        change(null, status: RxStatus.empty());
        if (context.mounted) {
          Get.snackbar("No Videos", "No video found.",
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      debugPrint("Fetch Live Video Error: $e");
      change(null, status: RxStatus.error("Failed to load videos"));
    }
  }
}
