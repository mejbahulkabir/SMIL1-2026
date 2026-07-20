import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_repo.dart';
import '../../data/constant.dart';
import 'assignment_table/assignment_table_model.dart';
import 'assignment_table/assignment_table_row.dart';
import 'model/assignment_model.dart';
import 'package:intl/intl.dart';

class AssignmentController extends GetxController with StateMixin {
  RxBool isLoading = false.obs;

  RxString className = ''.obs;
  RxString section = ''.obs;

  RxList<AssignmentModel> assignmentList =
      <AssignmentModel>[].obs;


  Rx<DateTime> currentMonth = DateTime.now().obs;
  Rx<DateTime> selectedDate = DateTime.now().obs;
  RxList<AssignmentTableModel> assignmentTableList =
      <AssignmentTableModel>[].obs;

  RxBool isTableLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAssignmentDetails();
  }

  void changeMonth(DateTime month) {
    currentMonth.value = month;
  }

  Map<String, List<AssignmentModel>> get assignmentByDate {
    final Map<String, List<AssignmentModel>> map = {};

    for (final item in assignmentList) {
      map.putIfAbsent(item.dateOfClass, () => []);
      map[item.dateOfClass]!.add(item);
    }

    return map;
  }

  List<AssignmentModel> getSelectedAssignments() {
    final key =
    DateFormat('yyyy-MM-dd').format(selectedDate.value);

    return assignmentByDate[key] ?? [];
  }

  bool hasAssignment(DateTime day) {
    final key =
    DateFormat('yyyy-MM-dd').format(day);

    return assignmentByDate.containsKey(key);
  }

  Future<void> fetchAssignmentDetails() async {
    change(null, status: RxStatus.loading());
    isLoading.value = true;

    const url =
        '${Constants.BASE_URL}get_classwork_details_date';

    final data = {
      'id': Constants.userId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: data,
        isFormUrlEncoded: true,
      );

      print("Assignment Response = $response");

      if (response['status']?.toString() == '200') {
        final List<dynamic> list =
            response['class_work_details'] ?? [];
        try {
          assignmentList.value = list
              .map((e) => AssignmentModel.fromJson(e))
              .toList();

          print("Assignment Count = ${assignmentList.length}");
        } catch (e, s) {
          print("MODEL ERROR => $e");
          print(s);
        }

        if (assignmentList.isNotEmpty) {
          className.value =
              assignmentList.first.className;

          section.value =
              assignmentList.first.section;
        }

        change(null, status: RxStatus.success());
      } else {
        assignmentList.clear();
        change(null, status: RxStatus.empty());
      }
    } catch (e) {
      print(e);
      change(null, status: RxStatus.error());
    } finally {
      isLoading.value = false;
    }
  }
  Future<bool> fetchAssignmentDetailsForDetails(String tableDate) async {
    isLoading.value = true;

    try {
      const url =
          '${Constants.BASE_URL}get_classwork_details_table';

      final data = {
        'id': Constants.userId,
        'date_of_class': tableDate,
      };

      final response = await ApiService.postRequest(
        url: url,
        data: data,
        isFormUrlEncoded: true,
      );

      print("Table Response = $response");

      if (response['status'].toString() == "200") {

        final List list =
        response["class_work_details"]["data"];

        assignmentTableList.value =
            list.map((e) => AssignmentTableModel.fromJson(e)).toList();


        return true;
      }

      return false;
    } catch (e) {
      print(e);
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}