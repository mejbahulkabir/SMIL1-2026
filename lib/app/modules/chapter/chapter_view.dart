import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/modules/pdf/pdf_list_view.dart';
import 'package:smil_flutter/app/modules/subject/subject_controller.dart';
import 'package:smil_flutter/app/modules/subject/subject_tile.dart';

import '../../data/constant.dart';
import '../videos/live_video_view.dart';
import 'chapter_controller.dart';

class ChapterListScreen extends StatelessWidget {
  final controller = Get.put(ChapterController());

  ChapterListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchChapters(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        title: Text(
          Constants.subjectName.toString(),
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
              itemCount: controller.chapterList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final chapter = controller.chapterList[index];
                return SubjectTile(
                    index: index,
                    subjectName: chapter.chapterName,
                    isSelected: controller.selectedIndex.value == index,
                    onTap: () {
                      if(Constants.pageDirection==("LiveClass")){
                        controller.selectedIndex.value == index;
                        Constants.chapterId=chapter.id;
                        Constants.chapterName=chapter.chapterName;
                        Get.to(() => LiveVideoView(),
                          transition: Transition.rightToLeftWithFade,
                          duration: const Duration(milliseconds: 500),
                        );
                      }
                      else if (Constants.pageDirection==("worksheet")){
                        controller.selectedIndex.value == index;
                        Constants.chapterId=chapter.id;
                        Constants.chapterName=chapter.chapterName;
                        Get.to(() => PdfListView(),
                          transition: Transition.rightToLeftWithFade,
                          duration: const Duration(milliseconds: 500),
                        );
                      }
                    });
              },
            ),
            onLoading: const Center(child: CircularProgressIndicator()),
            onEmpty: const Center(child: Text("No subjects available")),
            onError: (error) =>
                Center(child: Text(error ?? "Something went wrong")),
          ),
        ],
      ),
    );
  }
}
