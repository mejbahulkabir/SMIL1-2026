import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/api_repo.dart';
import '../../data/constant.dart';
import '../../data/logger.dart';
import '../../data/shared_preferences.dart';
import 'model/class_work_model.dart';

class ClassWorkController extends GetxController with StateMixin {
  RxList<ClassWorkModel> classWorkList = <ClassWorkModel>[].obs;
  RxInt selectedIndex = (-1).obs;
  RxBool isLoading = false.obs; // ✅ Added loading indicator

  @override
  void onInit() {
    super.onInit();

  }


  Future<void> fetchClassWorkDetails(BuildContext context) async {
    isLoading.value = true; // ✅ Start loading
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}get_classwork_details/';
    final requestData = {
      'id': Constants.userId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      AppLog.logPrint("Class Work Response: $response");

      if (response['status'] == '200') {
        final List classWorkJson = response['class_work_details'];
        classWorkList.value = classWorkJson
            .map((itemJson) => ClassWorkModel.fromJson(itemJson))
            .toList();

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
          Get.snackbar("No Data", "No class work found.",
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      AppLog.logPrint("Fetch class work error: $e");
      change(null, status: RxStatus.error("Failed to load class work"));
    } finally {
      isLoading.value = false; // ✅ Stop loading
    }
  }
}
