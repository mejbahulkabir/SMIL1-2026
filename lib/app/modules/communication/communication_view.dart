import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../assignment/assignment_view.dart';
import 'communication_controller.dart';

class CommunicationView extends StatelessWidget {
  final controller = Get.put(CommunicationController());

  CommunicationView({super.key});

  Future<void> _selectDate(RxString target) async {
    final picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      target.value = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35), // Brighter orange
        elevation: 0,
        toolbarHeight: 60,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 30,
          ),
        ),
        actions: [],
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Color(0x3681BCFF),
            ),
            child: Opacity(
              opacity: 0.2, // Make the background image semi-transparent
              child: Image.asset(
                'assets/images/education_pattern_background.png',
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    ClipPath(
                      clipper: BottomCurveClipper(),
                      child: Container(
                        height: 150,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFFF4C35), Color(0xFFFF4C35)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Text(
                          "Communication",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 22,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: Column(
                    children: [
                      TextField(
                        controller: controller.subjectController,
                        decoration: _inputDecoration("Subject"),
                      ),
                      const SizedBox(height: 15),
                      Obx(() => DropdownButtonFormField<String>(
                            decoration: _inputDecoration("Select request type"),
                            value: controller.selectedType.value.isEmpty
                                ? null
                                : controller.selectedType.value,
                            items: controller.requestTypeList
                                .map((type) => DropdownMenuItem(
                                    value: type,
                                    child: Text(
                                      type,
                                      style: const TextStyle(
                                          color: Color(0xFF103696),
                                          fontFamily: "Jua"),
                                    )))
                                .toList(),
                            onChanged: (val) =>
                                controller.selectedType.value = val ?? '',
                          )),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: Obx(() => InkWell(
                                  onTap: () => _selectDate(controller.fromDate),
                                  child: _dateBox(
                                      controller.fromDate.value, 'From'),
                                )),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Obx(() => InkWell(
                                  onTap: () => _selectDate(controller.toDate),
                                  child:
                                      _dateBox(controller.toDate.value, 'To'),
                                )),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: controller.messageController,
                        maxLines: 5,
                        decoration: _inputDecoration("Message"),
                      ),
                      const SizedBox(height: 20),
                      Obx(() => controller.isLoading.value
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: controller.submitRequest,
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFF103696)),
                                child: const Text(
                                  "Submit",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 22,
                                      fontFamily: 'Jua'),
                                ),
                              ),
                            )),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            // Navigate to request history if needed
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green),
                          child: const Text(
                            "View",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w400,
                                fontSize: 22,
                                fontFamily: 'Jua'),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Note : Request to the school authority for any query.\n- SNR Memorial Trust. All Right Reserved",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            fontFamily: 'Jua'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF103696), fontFamily: "Jua"),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.orangeAccent),
      ),
    );
  }

  Widget _dateBox(String value, String hint) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orangeAccent),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Text(
        value.isEmpty ? hint : value,
        style: TextStyle(color: Color(0xFF103696), fontFamily: "Jua"),
      ),
    );
  }
}
