import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/data/constant.dart';
import 'package:smil_flutter/app/modules/chapter/chapter_view.dart';
import 'package:smil_flutter/app/modules/subject/subject_controller.dart';
import 'package:smil_flutter/app/modules/subject/subject_tile.dart';

class SubjectListScreen extends StatelessWidget {
  final controller = Get.put(SubjectController());

  SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchSubjects(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        title: const Text(
          "Subjects",
          style: TextStyle(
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
              itemCount: controller.subjectList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.75,

              ),
              itemBuilder: (context, index) {
                final subject = controller.subjectList[index];
                return SubjectTile(
                    index: index,
                    subjectName: subject.subjectName,
                    isSelected: controller.selectedIndex.value == index,
                    onTap: (){
                      controller.selectedIndex.value == index;
                      Constants.subjectId=subject.id.toString();
                      Constants.subjectName=subject.subjectName.toString();
                      Get.to(() => ChapterListScreen(),
                        transition: Transition.rightToLeftWithFade,
                        duration: const Duration(milliseconds: 500),
                      );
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
