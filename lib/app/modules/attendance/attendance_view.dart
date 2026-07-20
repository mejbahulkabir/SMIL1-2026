import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../assignment/assignment_view.dart';
import 'attendance_controller.dart';
import 'calendar_widget.dart';

class AttendanceView extends StatelessWidget {
  final controller = Get.put(AttendanceController());

  AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchAttendance();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        centerTitle: true,
        leading: const BackButton(color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Stack(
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
            Column(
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
                          "Attendance",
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
                // Calendar Section
                Column(
                  children: [
                    const SizedBox(height: 10),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: CalendarWidget(
                        attendanceList: controller.attendanceList,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                const Spacer(),

                // Present and Absent Count
                 Obx(()=> Padding(
                    padding: const EdgeInsets.only(left: 16.0,right: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        StatusBox(
                          label: "PRESENT",
                          count: controller.presentCount.value,
                          color: Colors.green,
                        ),
                        StatusBox(
                          label: "ABSENT",
                          count: controller.absentCount.value,
                          color: Colors.red,
                        ),
                      ],
                    ),
                                   ),
                 ),

                const SizedBox(height: 30),

                // Late Reason Button
                Padding(
                  padding: const EdgeInsets.only(left: 16.0,right: 16.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Add navigation or logic here
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF002F91), // Deep Blue
                        padding: const EdgeInsets.symmetric(vertical: 14), // No horizontal padding
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Late Reason",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ),


                const SizedBox(height: 20),
              ],
            ),
          ],
        );
      }),
    );
  }
}

class StatusBox extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const StatusBox({
    super.key,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        "$label : $count",
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}
