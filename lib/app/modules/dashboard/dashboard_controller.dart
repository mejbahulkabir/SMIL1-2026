import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import '../login/models/switch_child_info.dart';
import '../pdf/pdf_view_screen.dart';
import 'model/invitation_model.dart';

class DashboardController extends GetxController with StateMixin<void> {
  RxString pdfUrl = ''.obs;

  Future<void> fetchSyllabusPdf(BuildContext context) async {
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}syllabus_pdf_find/';
    final requestData = {
      'student_id': Constants.userId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      debugPrint("Syllabus PDF Response: $response");

      if (response['status'] == '200') {
        final String link = response['pdf_syllabus'] ?? '';
        pdfUrl.value = link;
        debugPrint("PDF URL: $link");
        change(null, status: RxStatus.success());
        Get.to(() =>
            PdfViewScreen(
              url: pdfUrl.value, date: "", chapterName: "Syllabus", noticeForm: '', isDownloade: true,),
          transition: Transition.rightToLeftWithFade,
          duration: const Duration(milliseconds: 500),
        );
      } else if (response['status'] == '206') {
        if (context.mounted) {
          Get.snackbar("Session Expired", "Please login again.",
              backgroundColor: Colors.red, colorText: Colors.white);
          Get.offAllNamed('/login');
        }
      } else {
        change(null, status: RxStatus.empty());
        if (context.mounted) {
          Get.snackbar("No PDF Found", response['message'] ?? '',
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      debugPrint("Fetch Syllabus PDF Error: $e");
      change(null, status: RxStatus.error("Failed to load syllabus PDF"));
    }
  }
  Future<void> fetchAcademicCalendarPdf(BuildContext context) async {
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}academic_calendar/';
    final requestData = {
      'student_id': Constants.userId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      debugPrint("Syllabus PDF Response: $response");

      if (response['status'] == '200') {
        final String link = response['message'][0]['pdf_url'].toString() ?? '';
        pdfUrl.value = link;
        debugPrint("PDF URL: $link");
        change(null, status: RxStatus.success());
        Get.to(() =>
            PdfViewScreen(
              url: pdfUrl.value, date: "", chapterName: "Academic Calendar", noticeForm: '', isDownloade: true,),
          transition: Transition.rightToLeftWithFade,
          duration: const Duration(milliseconds: 500),
        );
      } else if (response['status'] == '206') {
        if (context.mounted) {
          Get.snackbar("Session Expired", "Please login again.",
              backgroundColor: Colors.red, colorText: Colors.white);
          Get.offAllNamed('/login');
        }
      } else {
        change(null, status: RxStatus.empty());
        if (context.mounted) {
          Get.snackbar("No PDF Found", response['message'] ?? '',
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      debugPrint("Fetch Syllabus PDF Error: $e");
      change(null, status: RxStatus.error("Failed to load syllabus PDF"));
    }
  }

  final invitationModel = Rxn<InvitationModel>();
  final isLoading = false.obs;

  final dio = Dio();

  Future<void> fetchInvitation() async {
    try {
      isLoading.value = true;

      final response = await dio.post(
        "${Constants.BASE_URL}invitaion",
        options: Options(
          headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
          },
        ),
      );

      isLoading.value = false;

      if (response.statusCode == 200) {
        final data = json.decode(response.data);
        print("Raw data: ${data}");
        final invitationType = data['invitaion_type'].toString();
        final invitationUrl = data['invitaion_details'].toString();
        print("Call X");
        if (invitationType == '1') {
          print("Call 1");
          showImageDialog(invitationUrl);
        } else if (invitationType == '2') {
          print("Call 2");
          showGifDialog(invitationUrl);
        }
      }
    } catch (e) {
      isLoading.value = false;
      print("Error: $e");
    }
  }
  void showImageDialog(String imageUrl) {
    Get.dialog(
      AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            InkWell(
              onTap: (){
                Get.back();
              },
              child: const Icon(
                Icons.cancel,
                color: Colors.black,
                size: 30,
              ),
            ),
            Image.network(imageUrl),


          ],
        ),
      ),
      barrierDismissible: true,
    );
  }


  void showGifDialog(String gifUrl) {
    Get.defaultDialog(
      title: '',
      content: Image.network(gifUrl), // you can use CachedNetworkImage or custom player for better performance
      barrierDismissible: true,
    );
  }
}