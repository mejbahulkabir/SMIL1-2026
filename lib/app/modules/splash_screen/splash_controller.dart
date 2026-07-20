import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import '../../data/shared_preferences.dart';


class SplashController extends GetxController with StateMixin {

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  Future<void> navigate() async {
    await Future.delayed(const Duration(milliseconds: 1800));

    String? isLoggedIn =
    SharedPrefsHelper.getString('USERID');
    if (isLoggedIn != null) {
      Get.offAllNamed("/dashboard");
    } else {
      Get.offAllNamed("/login");
    }
  }
}


