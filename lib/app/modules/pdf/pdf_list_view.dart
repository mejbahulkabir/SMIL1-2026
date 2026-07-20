import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smil_flutter/app/modules/pdf/pdf_controller.dart';
import 'package:smil_flutter/app/modules/pdf/pdf_view_screen.dart';
import 'package:smil_flutter/app/modules/subject/subject_controller.dart';
import 'package:smil_flutter/app/modules/subject/subject_tile.dart';

import '../../data/constant.dart';

class PdfListView extends StatelessWidget {
  final controller = Get.put(PdfController());

  PdfListView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchPdfList(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        title: Text(
          Constants.chapterName.toString(),
          style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 22,
              color: Colors.white,
              fontFamily: "Kanit"
          ),
        ),
        centerTitle: true,
        leading: const BackButton(color: Colors.white),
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
          controller.obx(
            (_) => GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.pdfList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.95,
              ),
              itemBuilder: (context, index) {
                final pdfView = controller.pdfList[index];
                return SubjectTile(
                    index: index,
                    subjectName: pdfView.chapterName,
                    isSelected: controller.selectedIndex.value == index,
                    onTap: () {
                      final DateTime parsedDate = DateTime.parse(pdfView.createdDate);
                      String formatted1 = DateFormat('dd MMM yyyy').format(parsedDate);
                      Get.to(PdfViewScreen(url: pdfView.worksheetUrl, date: formatted1, chapterName: pdfView.chapterName, noticeForm: '', isDownloade: true,));
                    });
              },
            ),
            onLoading: const Center(child: CircularProgressIndicator()),
            onEmpty: const Center(child: Text("No pdf available")),
            onError: (error) =>
                Center(child: Text(error ?? "Something went wrong")),
          ),
        ],
      ),
    );
  }
}
