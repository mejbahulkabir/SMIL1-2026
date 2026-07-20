import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import 'model/pdf_model.dart';


class PdfController extends GetxController with StateMixin {
  RxInt selectedIndex = (-1).obs;
  RxList<PdfModel> pdfList = <PdfModel>[].obs;

  Future<void> fetchPdfList(BuildContext context) async {
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}worksheet_list';
    final requestData = {
      'student_id': Constants.userId,
      'subject_id': Constants.subjectId,
      'chapter_id': Constants.chapterId,
    };
    print("requestData::=> $requestData");

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      debugPrint("PDF List Response: $response");

      if (response['status'] == '200') {
        final List pdfJson = response['message'];
        pdfList.value =
            pdfJson.map((e) => PdfModel.fromJson(e)).toList();
        change(null, status: RxStatus.success());
      } else {
        change(null, status: RxStatus.empty());
        if (context.mounted) {
          Get.snackbar("No PDFs", "No worksheets found.",
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      debugPrint("Fetch PDF error: $e");
      change(null, status: RxStatus.error("Failed to load worksheets"));
    }
  }
}