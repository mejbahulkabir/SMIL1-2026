import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../data/constant.dart';
import 'model/communication_request_model.dart';

class CommunicationController extends GetxController {
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  final requestTypeList = [
    'Select request type',
    'Leave Request',
    'Request for Id',
    'Request for Uniform',
    'Request for Books',
    'Request for Special',
  ];

  final selectedType = ''.obs;
  final fromDate = ''.obs;
  final toDate = ''.obs;

  final isLoading = false.obs;

  Future<void> submitRequest() async {
    if (_validateInputs()) {
      isLoading.value = true;

      final request = CommunicationRequest(
        subject: subjectController.text,
        requestType: selectedType.value,
        fromDate: fromDate.value,
        toDate: toDate.value,
        message: messageController.text,
      );

      try {
        final response = await http.post(
          Uri.parse('${Constants.BASE_URL}/send_request/'),
          body: request.toJson(Constants.userId), // Replace USER_ID
        );

        final data = json.decode(response.body);
        Get.snackbar(
          "Message",
          data['message'],
          backgroundColor: Colors.blue.shade100,
          colorText: Colors.black,
        );

        if (data['status'] == '200') {
          _clearForm();
        }
      } catch (e) {
        Get.snackbar("Error", "Failed to submit request");
      } finally {
        isLoading.value = false;
      }
    }
  }

  bool _validateInputs() {
    if (subjectController.text.isEmpty ||
        selectedType.value.isEmpty ||
        selectedType.value == 'Select request type' ||
        fromDate.value.isEmpty ||
        toDate.value.isEmpty ||
        messageController.text.isEmpty) {
      Get.snackbar("Error", "All fields are mandatory",
          backgroundColor: Colors.red.shade100, colorText: Colors.black);
      return false;
    }
    return true;
  }

  void _clearForm() {
    subjectController.clear();
    messageController.clear();
    selectedType.value = '';
    fromDate.value = '';
    toDate.value = '';
  }
}
