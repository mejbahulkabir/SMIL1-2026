import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/modules/home_work/model/home_work_model.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import '../../data/logger.dart';

class HomeWorkController extends GetxController with StateMixin {
  RxList<HomeWorkModel> homeWorkList = <HomeWorkModel>[].obs;
  RxInt selectedIndex = (-1).obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> fetchHomeWorkDetails(BuildContext context) async {
    isLoading.value = true;
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}get_homework_details/';
    final requestData = {
      'id': Constants.userId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      AppLog.logPrint("Homework Response: ${response.toString()}");

      if (response['status'] == '200') {
        final homeworkJson = response['home_work_details'];

        if (homeworkJson != null && homeworkJson is List) {
          homeWorkList.value = homeworkJson
              .map((itemJson) => HomeWorkModel.fromJson(itemJson))
              .toList();

          change(null, status: RxStatus.success());
        } else {
          AppLog.logPrint("home_work_details is null or not a list");
          homeWorkList.clear();
          change(null, status: RxStatus.empty());
        }
      } else if (response['status'] == '206') {
        if (context.mounted) {
          Get.snackbar("Session Expired", "Please login again.",
              backgroundColor: Colors.red, colorText: Colors.white);
          Get.offAllNamed('/login');
        }
      } else {
        homeWorkList.clear();
        change(null, status: RxStatus.empty());
        if (context.mounted) {
          Get.snackbar("No Data", "No homework found.",
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      AppLog.logPrint("Fetch homework error: $e");
      change(null, status: RxStatus.error("Failed to load homework"));
    } finally {
      isLoading.value = false;
    }
  }
}
