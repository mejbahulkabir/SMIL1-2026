import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/modules/home_work/home_work_controller.dart';

class HomeWorkView extends StatefulWidget {
  const HomeWorkView({super.key});

  @override
  State<HomeWorkView> createState() => _HomeWorkViewState();
}

class _HomeWorkViewState extends State<HomeWorkView> {
  final controller = Get.put(HomeWorkController());

  @override
  Widget build(BuildContext context) {
    controller.fetchHomeWorkDetails(context);
    return Scaffold(
      backgroundColor: const Color(0xffdff1ff),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        title: const Text("Home Work", style: TextStyle(color: Colors.white)),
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
            Padding(
              padding: const EdgeInsets.only(left: 16.0,right: 16.0),
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.homeWorkList.length,
                itemBuilder: (context, index) {
                  final item = controller.homeWorkList[index];

                  return Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Color(0xFF081FB4), width: 2),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(
                              color: Colors.grey,
                              blurRadius: 2,
                              offset: Offset(2, 2)),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFBEB3),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(item.subject,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontFamily: "Kanit",
                                        color: const Color(0xFF001374),
                                        fontWeight: FontWeight.w400)),
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  const Icon(Icons.calendar_today,
                                      color: Colors.red, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    item.assignDate,
                                    style: const TextStyle(color: Color(0xFFFF0707),fontFamily: "Kanit",
                                        fontWeight: FontWeight.w700,fontSize: 14,),
                                  ),
                                ],
                              )
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            item.topic,
                            style: const TextStyle(fontFamily: "Kanit",
                            fontWeight: FontWeight.w700,fontSize: 16,),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
