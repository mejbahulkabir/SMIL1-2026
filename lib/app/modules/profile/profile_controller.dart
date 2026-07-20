import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_notifier.dart';
import 'package:get/get.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import '../../data/shared_preferences.dart';
import 'model/profile_model.dart';

class ProfileController extends GetxController with StateMixin {
  var student_name="".obs;

  @override
  void onInit() {
    change("", status: RxStatus.success());
    super.onInit();

  }
  Widget loaderWidget() {
    return obx(
          (state) => const SizedBox(),
      onLoading: Positioned.fill(
        child: ColoredBox(
          color: Colors.black26,
          child: Center(child: Image.asset(
            'assets/images/gif-loader.gif',
            width: 100,
            height: 100,
          )
          ),
        ),
      ),
    );
  }

  final Rxn<StudentProfileModel> studentProfile = Rxn<StudentProfileModel>();

  Future<void> fetchStudentProfile(BuildContext context) async {
    change(null, status: RxStatus.loading());
    const url = '${Constants.BASE_URL}student_profile/';
    final requestData = {'id': Constants.userId};
    print("Print URL::=> ${url}${requestData}");

    try {
      final data = await ApiService.postRequest(
        url: url,
        data: requestData,
        isFormUrlEncoded: true,
      );

      debugPrint("Student Profile Response: $data");

      if (data['status'].toString() == '200') {
        final List profiles = data['student_details'];
        student_name.value=SharedPrefsHelper.getString("PROFILENAME").toString();
        if (profiles.isNotEmpty) {
          final profile = StudentProfileModel.fromJson(profiles[0]);

          // Save to your controller state if needed
          studentProfile.value = profile;

          change(null, status: RxStatus.success());
        }
      } else {
        change(null, status: RxStatus.success());
        if (context.mounted) {
          Get.snackbar("Error", data['message'],
              backgroundColor: Colors.red, colorText: Colors.white);
        }
      }
    } catch (e) {
      change(null, status: RxStatus.success());
      debugPrint("Profile Fetch Error: $e");
      if (context.mounted) {
        Get.snackbar("Error", "Failed to fetch profile",
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    }
  }


}