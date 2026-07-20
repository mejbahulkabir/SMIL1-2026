import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../pdf/pdf_view_screen.dart';
import 'assignment_controller.dart';
import 'assignment_table/assignment_table_view.dart';

class AssignmentCalendar extends StatefulWidget {
  final AssignmentController controller;

  const AssignmentCalendar({
    super.key,
    required this.controller,
  });

  @override
  State<AssignmentCalendar> createState() =>
      _AssignmentCalendarState();
}

class _AssignmentCalendarState
    extends State<AssignmentCalendar> {
  List<DateTime> days = [];

  @override
  void initState() {
    super.initState();
    generateCalendar();
  }

  void generateCalendar() {
    final month =
        widget.controller.currentMonth.value;

    final firstDay =
    DateTime(month.year, month.month, 1);

    final lastDay =
    DateTime(month.year, month.month + 1, 0);

    final List<DateTime> temp = [];

    int startOffset = firstDay.weekday % 7;

    for (int i = 0; i < startOffset; i++) {
      temp.add(
        firstDay.subtract(
          Duration(days: startOffset - i),
        ),
      );
    }

    for (int i = 1; i <= lastDay.day; i++) {
      temp.add(
        DateTime(
          month.year,
          month.month,
          i,
        ),
      );
    }

    while (temp.length % 7 != 0) {
      temp.add(
        temp.last.add(
          const Duration(days: 1),
        ),
      );
    }

    days = temp;
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      generateCalendar();

    return Column(
      children: [
        const SizedBox(height: 10),

        /// Assignment Count
        Container(
          margin: const EdgeInsets.symmetric(
            horizontal: 12,
          ),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green.shade100,
            borderRadius:
            BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [
              const Text(
                "🎯",
                style: TextStyle(fontSize: 24),
              ),
              const SizedBox(width: 8),
              Text(
                "${widget.controller.assignmentList.length} Assignments Available",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 15),

        /// Month Header
        Padding(
          padding:
          const EdgeInsets.symmetric(
              horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFFF7043),
                    borderRadius:
                    BorderRadius.circular(
                        20),
                  ),
                  child: Center(
                    child: Text(
                      "📅 ${DateFormat('MMMM yyyy').format(widget.controller.currentMonth.value)}",
                      style:
                      const TextStyle(
                        color: Colors.white,
                        fontWeight:
                        FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              CircleAvatar(
                backgroundColor:
                Colors.orange,
                child: IconButton(
                  icon: const Icon(
                    Icons.chevron_left,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    widget.controller
                        .changeMonth(
                      DateTime(
                        widget
                            .controller
                            .currentMonth
                            .value
                            .year,
                        widget
                            .controller
                            .currentMonth
                            .value
                            .month -
                            1,
                      ),
                    );
                    setState(() {});
                  },
                ),
              ),

              const SizedBox(width: 8),

              CircleAvatar(
                backgroundColor:
                Colors.orange,
                child: IconButton(
                  icon: const Icon(
                    Icons.chevron_right,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    widget.controller
                        .changeMonth(
                      DateTime(
                        widget
                            .controller
                            .currentMonth
                            .value
                            .year,
                        widget
                            .controller
                            .currentMonth
                            .value
                            .month +
                            1,
                      ),
                    );
                    setState(() {});
                  },
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 15),

        /// Week Header
        const Padding(
          padding:
          EdgeInsets.symmetric(
              horizontal: 8),
          child: Row(
            mainAxisAlignment:
            MainAxisAlignment
                .spaceAround,
            children: [
              Text("🌞"),
              Text("📚"),
              Text("✏️"),
              Text("🎨"),
              Text("🧮"),
              Text("🏆"),
              Text("🎉"),
            ],
          ),
        ),

        const SizedBox(height: 8),

        const Row(
          mainAxisAlignment:
          MainAxisAlignment.spaceAround,
          children: [
            Text("SUN"),
            Text("MON"),
            Text("TUE"),
            Text("WED"),
            Text("THU"),
            Text("FRI"),
            Text("SAT"),
          ],
        ),

        const SizedBox(height: 10),

        Expanded(
          child: GridView.builder(
            physics:
            const NeverScrollableScrollPhysics(),
            itemCount: days.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (_, index) {
              final day = days[index];

              final hasData =
              widget.controller
                  .hasAssignment(day);

              final isSelected =
                  DateFormat(
                      'yyyy-MM-dd')
                      .format(day) ==
                      DateFormat(
                          'yyyy-MM-dd')
                          .format(widget
                          .controller
                          .selectedDate
                          .value);

              return GestureDetector(
                onTap: () async {
                  await widget.controller.fetchAssignmentDetailsForDetails(
                      DateFormat('yyyy-MM-dd').format(day));

                  Get.to(() => AssignmentTableView());
                },
                child:
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.all(4),
                  transform: isSelected
                      ? (Matrix4.identity()..scale(1.08))
                      : Matrix4.identity(),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? const LinearGradient(
                      colors: [
                        Color(0xFF0D47A1),
                        Color(0xFF1976D2),
                      ],
                    )
                        : hasData
                        ? const LinearGradient(
                      colors: [
                        Color(0xFF4FC3F7),
                        Color(0xFF1976D2),
                      ],
                    )
                        : null,
                    color: (!isSelected && !hasData)
                        ? Colors.white
                        : null,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? Colors.orange
                          : Colors.grey.shade300,
                      width: isSelected ? 3 : 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isSelected
                            ? Colors.orange.withOpacity(.35)
                            : hasData
                            ? Colors.blue.withOpacity(.25)
                            : Colors.black12,
                        blurRadius: isSelected ? 12 : 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${day.day}",
                          style: TextStyle(
                            fontSize: isSelected ? 18 : 16,
                            fontWeight: FontWeight.bold,
                            color: (isSelected || hasData)
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                        if (hasData) ...[
                          const SizedBox(height: 1),
                          Icon(
                            isSelected
                                ? Icons.celebration
                                : Icons.star_rounded,
                            size: 10,
                            color: Colors.amber.shade300,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
    });
  }

  void _showAssignmentBottomSheet(
      BuildContext context,
      List assignments,
      DateTime day,
      ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor:
      Colors.transparent,
      builder: (_) {
        return Container(
          height:
          MediaQuery.of(context)
              .size
              .height *
              .60,
          decoration:
          const BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.vertical(
              top: Radius.circular(25),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),

              Container(
                width: 60,
                height: 6,
                decoration:
                BoxDecoration(
                  color: Colors
                      .grey.shade400,
                  borderRadius:
                  BorderRadius
                      .circular(20),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                "📚 Assignments",
                style:
                const TextStyle(
                  fontSize: 22,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              Text(
                DateFormat(
                    'dd MMM yyyy')
                    .format(day),
              ),

              const SizedBox(height: 20),

              Expanded(
                child:
                ListView.builder(
                  itemCount:
                  assignments.length,
                  itemBuilder:
                      (_, index) {
                    final item =
                    assignments[
                    index];

                    return Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.blue.shade50,
                            Colors.orange.shade50,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.08),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade100,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.school,
                                  color: Colors.orange,
                                ),
                              ),

                              const SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Class ${item.className}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      "Section ${item.section}",
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),

                          Row(
                            children: [
                              if (item.classWork.isNotEmpty)
                                Expanded(
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                      Colors.blue.shade600,
                                      foregroundColor:
                                      Colors.white,
                                      shape:
                                      RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(14),
                                      ),
                                    ),
                                    icon: const Icon(Icons.menu_book),
                                    label: const Text("Class And Home Work"),
                                    onPressed: () {
                                      Get.to(
                                            () => PdfViewScreen(
                                          url: item.classWork,
                                          date: item.dateOfClass,
                                          chapterName: "Class Work",
                                          noticeForm: '',
                                          isDownloade: true,
                                        ),
                                      );
                                    },
                                  ),
                                ),

                              if (item.classWork.isNotEmpty &&
                                  item.homeWork.isNotEmpty)
                                const SizedBox(width: 10),

                              if (item.homeWork.isNotEmpty)
                                Expanded(
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                      Colors.orange.shade600,
                                      foregroundColor:
                                      Colors.white,
                                      shape:
                                      RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(14),
                                      ),
                                    ),
                                    icon: const Icon(Icons.home_work),
                                    label: const Text("Home Work"),
                                    onPressed: () {
                                      Get.to(
                                            () => PdfViewScreen(
                                          url: item.homeWork,
                                          date: item.dateOfClass,
                                          chapterName: "Home Work",
                                          noticeForm: '',
                                          isDownloade: true,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}