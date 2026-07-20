import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'attendance_controller.dart';
import 'model/attendance_info.dart';

class CalendarWidget extends StatefulWidget {
  final List<AttendanceInfo> attendanceList;

  const CalendarWidget({super.key, required this.attendanceList});

  @override
  State<CalendarWidget> createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  final controller = Get.find<AttendanceController>();

  late List<DateTime> calendarDays;

  @override
  void initState() {
    super.initState();
    generateCalendar();
  }

  void generateCalendar() {
    final first =
    DateTime(controller.currentMonth.value.year, controller.currentMonth.value.month, 1);
    final last =
    DateTime(controller.currentMonth.value.year, controller.currentMonth.value.month + 1, 0);
    final days = <DateTime>[];

    for (int i = 0; i < first.weekday - 1; i++) {
      days.add(first.subtract(Duration(days: first.weekday - i - 1)));
    }

    for (int i = 0; i < last.day; i++) {
      days.add(DateTime(controller.currentMonth.value.year, controller.currentMonth.value.month, i + 1));
    }

    while (days.length % 7 != 0) {
      days.add(days.last.add(const Duration(days: 1)));
    }

    setState(() {
      calendarDays = days;
    });
  }

  @override
  void didUpdateWidget(covariant CalendarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    generateCalendar();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Month Navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              DateFormat('MMMM yyyy').format(controller.currentMonth.value),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w400,fontFamily: "Jua",color: Color(0xFF080F91)),
            ),
            Row(
              children: [
                Container(
                  height: 26,
                  width: 26,
                  decoration: const BoxDecoration(
                    color: Color(0xFF001374), // Circular blue background
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.chevron_left, color: Colors.white), // Icon color
                    onPressed: () {
                      final newMonth = DateTime(
                        controller.currentMonth.value.year,
                        controller.currentMonth.value.month - 1,
                      );
                      controller.changeMonth(newMonth);
                      generateCalendar();
                    },
                  ),
                ),
                SizedBox(width: 20,),

                Container(
                  height: 26,
                  width: 26,
                  decoration: const BoxDecoration(
                    color: Color(0xFF001374), // Circular blue background
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.chevron_right, color: Colors.white), // White icon
                    onPressed: () {
                      final newMonth = DateTime(
                        controller.currentMonth.value.year,
                        controller.currentMonth.value.month + 1,
                      );
                      controller.changeMonth(newMonth);
                      generateCalendar();
                    },
                  ),
                ),

              ],
            ),

          ],
        ),

        const SizedBox(height: 8),

        // Weekday Headers
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("MON", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "Jua")),
            Text("TUE", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "Jua")),
            Text("WED", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "Jua")),
            Text("THU", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "Jua")),
            Text("FRI", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "Jua")),
            Text("SAT", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "Jua")),
            Text("SUN", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "Jua",color: Colors.red)),
          ],
        ),

        const SizedBox(height: 8),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: calendarDays.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 2, // tighter spacing
            crossAxisSpacing: 2,
            childAspectRatio: 1.3, // slightly more square
          ),
          itemBuilder: (_, index) {
            final day = calendarDays[index];
            final attendance = widget.attendanceList.firstWhereOrNull(
                    (element) => element.date == DateFormat('yyyy-MM-dd').format(day));
            final isCurrentMonth = day.month == controller.currentMonth.value.month;

            return Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: attendance != null && isCurrentMonth
                    ? getStatusColor(attendance.status)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  "${day.day}",
                  style: TextStyle(
                      color: isCurrentMonth ? attendance != null
                          ? Colors.white:Colors.red : Colors.grey,
                      fontWeight: FontWeight.w400,
                      fontFamily: "Jua"
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'p':
        return Colors.green;
      case 'a':
        return Colors.red;
      case 'h':
        return Colors.orange;
      case 'l':
        return Colors.blueGrey;
      default:
        return Colors.grey.shade200;
    }
  }
}
