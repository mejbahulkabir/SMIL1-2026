import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/data/constant.dart';
import 'package:smil_flutter/app/modules/web_view/web_view_action_controller.dart';
import 'package:smil_flutter/app/modules/web_view/web_view_page.dart';

import '../../data/api_repo.dart';
import '../../data/logger.dart';

class PayOnlineController extends GetxController with StateMixin {
  var isLoading = false.obs;
  var payUrl = ''.obs;

  Future<void> fetchPayOnlineUrl(BuildContext context) async {
    isLoading.value = true;
    change(null, status: RxStatus.loading());

    const url = "${Constants.BASE_URL}payonline";
    final requestData = {
      'student_id': Constants.userId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );
      AppLog.logPrint("Pay Online Response: $response");
      payUrl.value = response['online_link'];
      change(null, status: RxStatus.success());
      Get.to(
        () => const WebViewPage(),
        binding: BindingsBuilder(() {
          Get.put(WebViewActionController(payUrl.value));
        }),
      );
    } catch (e) {
      AppLog.logPrint("Fetch pay link error: $e");
      change(null, status: RxStatus.error("Failed to load payment link"));
      if (context.mounted) {
        Get.snackbar("Error", "Server error occurred.",
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } finally {
      isLoading.value = false;
    }
  }
}
