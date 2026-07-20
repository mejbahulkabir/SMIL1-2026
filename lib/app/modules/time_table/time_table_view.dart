import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/modules/time_table/time_table_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/modules/time_table/time_table_controller.dart';

class TimeTableView extends StatefulWidget {
  @override
  State<TimeTableView> createState() => _TimeTableViewState();
}

class _TimeTableViewState extends State<TimeTableView> {
  final controller = Get.put(TimeTableController());

  final List<Color> cellColors = [
    Colors.orange.shade100,
    Colors.green.shade100,
    Colors.blue.shade100,
    Colors.purple.shade100,
    Colors.yellow.shade100,
    Colors.teal.shade100,
  ];

  @override
  void initState() {
    super.initState();
    // Force landscape mode
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    controller.fetchTimeTable();
  }

  @override
  void dispose() {
    // Reset to allow all orientations when screen is closed
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SafeArea(
          child: Column(
            children: [
              _buildAppBar(),
              Expanded(
                child: Scrollbar(
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Table(
                          border: TableBorder.all(color: Colors.grey),
                          defaultColumnWidth: FixedColumnWidth(110),
                          children: [
                            _buildHeaderRow(),
                            ...List.generate(controller.timeList.length,
                                (index) {
                              final t = controller.timeList[index];
                              return _buildTableRow(t, index);
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.fetchTimeTable,
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      height: 60,
      width: double.infinity,
      color: const Color(0xFFFF4C35),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              Get.back();
            },
            child: const Padding(
              padding: EdgeInsets.only(left: 15.0),
              child: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
          const Text(
            "Time Table",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Text(
            "Time Table",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFF4C35),
            ),
          ),
        ],
      ),
    );
  }

  TableRow _buildHeaderRow() {
    return const TableRow(
      decoration: BoxDecoration(color: Color(0xFF002F91)),
      children: [
        _HeaderCell(text: 'PERIODS'),
        _HeaderCell(text: 'MON'),
        _HeaderCell(text: 'TUE'),
        _HeaderCell(text: 'WED'),
        _HeaderCell(text: 'THU'),
        _HeaderCell(text: 'FRI'),
        _HeaderCell(text: 'SAT'),
      ],
    );
  }

  TableRow _buildTableRow(var t, int rowIndex) {
    return TableRow(
      children: [
        _ColorCell(text: t.time, color: Colors.grey.shade200),
        _ColorCell(
            text: t.subject1, color: cellColors[rowIndex % cellColors.length]),
        _ColorCell(
            text: t.subject2,
            color: cellColors[(rowIndex + 1) % cellColors.length]),
        _ColorCell(
            text: t.subject3,
            color: cellColors[(rowIndex + 2) % cellColors.length]),
        _ColorCell(
            text: t.subject4,
            color: cellColors[(rowIndex + 3) % cellColors.length]),
        _ColorCell(
            text: t.subject5,
            color: cellColors[(rowIndex + 4) % cellColors.length]),
        controller.isSaturday.value
            ? _ColorCell(
                text: t.subject6,
                color: cellColors[(rowIndex + 5) % cellColors.length])
            : const SizedBox.shrink(),
      ],
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontFamily: "Jua"
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _ColorCell extends StatelessWidget {
  final String text;
  final Color color;

  const _ColorCell({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      alignment: Alignment.center,
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14,fontFamily: "Jua"),
        textAlign: TextAlign.center,
      ),
    );
  }
}
