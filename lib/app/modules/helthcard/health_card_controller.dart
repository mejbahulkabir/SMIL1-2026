import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import 'health_card_model.dart';

class HealthCardController extends GetxController with StateMixin<void> {
  final healthCard = Rxn<HealthCardModel>();

  Future<void> fetchHealthCardDetails(BuildContext context) async {
    change(null, status: RxStatus.loading());

    const url = '${Constants.BASE_URL}health_card';
    final requestData = {'student_id': Constants.userId};

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      debugPrint("Health Card Response: $response");

      if (response['status'] == '200') {
        final cardDetails = response['card_details'];
        healthCard.value = HealthCardModel.fromJson(cardDetails);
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
          Get.snackbar("Error", response['message'],
              backgroundColor: Colors.orange, colorText: Colors.white);
        }
      }
    } catch (e) {
      debugPrint("Fetch error: $e");
      change(null, status: RxStatus.error("Failed to load health card"));
    }
  }
}
