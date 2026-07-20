import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../assignment_controller.dart';

class AssignmentTableView extends StatefulWidget {
  const AssignmentTableView({super.key});

  @override
  State<AssignmentTableView> createState() => _AssignmentTableViewState();
}

class _AssignmentTableViewState extends State<AssignmentTableView> {
  final AssignmentController controller =
  Get.find<AssignmentController>();

  final List<Color> rowColors = [
    Colors.orange.shade100,
    Colors.green.shade100,
    Colors.blue.shade100,
    Colors.purple.shade100,
    Colors.yellow.shade100,
    Colors.teal.shade100,
    Colors.pink.shade100,
  ];
  @override
  void initState() {
    super.initState();
    // Force landscape mode
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    super.dispose();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.isTableLoading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (controller.assignmentTableList.isEmpty) {
            return const Center(
              child: Text(
                "No Class Work Available",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }

          return Column(
            children: [

              _buildAppBar(),

              Expanded(
                child: Scrollbar(
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Table(
                          border: TableBorder.all(
                            color: Colors.grey.shade300,
                          ),
                          columnWidths: const {
                            0: FixedColumnWidth(90),   // Period
                            1: FixedColumnWidth(150),  // Subject
                            2: FixedColumnWidth(320),  // Class Work
                            3: FixedColumnWidth(320),  // Home Work
                            4: FixedColumnWidth(140),  // Submission
                          },
                          children: [

                            _header(),

                            ...List.generate(
                              controller.assignmentTableList.length,
                                  (index) {
                                final item =
                                controller.assignmentTableList[index];

                                return _row(item, index);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      height: 60,
      color: const Color(0xFFFF4C35),
      child: Row(
        children: [

          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),

          const Expanded(
            child: Center(
              child: Text(
                "Assignment Details",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              controller.fetchAssignmentDetailsForDetails(
                controller.selectedDate.value
                    .toString()
                    .substring(0, 10),
              );
            },
            icon: const Icon(
              Icons.refresh,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  TableRow _header() {
    return const TableRow(
      decoration: BoxDecoration(
        color: Color(0xFF002F91),
      ),
      children: [

        _HeaderCell("Period"),
        _HeaderCell("Subject"),
        /*_HeaderCell("Teacher"),*/
        _HeaderCell("Class Work"),
        _HeaderCell("Home Work"),
        _HeaderCell("Submission"),

      ],
    );
  }

  TableRow _row(dynamic item, int index) {

    final color = rowColors[index % rowColors.length];

    return TableRow(
      children: [

        _ColorCell(
          text: item.period,
          color: color,
        ),

        _ColorCell(
          text: item.subject,
          color: color,
        ),

        /*_ColorCell(
          text: item.teacherName,
          color: color,
        ),*/

        _ColorCell(
          text: item.classWork.isEmpty
              ? "-"
              : item.classWork,
          color: color,
        ),

        _ColorCell(
          text: item.homeWork.isEmpty
              ? "-"
              : item.homeWork,
          color: color,
        ),

        _ColorCell(
          text: item.submissionDate.isEmpty ||
              item.submissionDate == "null"
              ? "-"
              : item.submissionDate,
          color: color,
        ),
      ],
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;

  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}

class _ColorCell extends StatelessWidget {
  final String text;
  final Color color;

  const _ColorCell({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 85,
      ),
      alignment: Alignment.center,
      color: color,
      padding: const EdgeInsets.all(10),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 14,
          height: 1.4,
        ),
      ),
    );
  }
}