import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/constant.dart';
import '../subject/subject_view.dart';
import 'menu_tile.dart';

class OnlineSupportView extends StatefulWidget {
  const OnlineSupportView({super.key});

  @override
  State<OnlineSupportView> createState() => _OnlineSupportViewState();
}

class _OnlineSupportViewState extends State<OnlineSupportView> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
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
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Color(0x3681BCFF),
            ),
            child: Opacity(
              opacity: 0.2,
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
                        "Online Support",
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
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 0;
                        });
                        Constants.pageDirection = "LiveClass";
                        Get.to(() => SubjectListScreen(),
                          transition: Transition.rightToLeftWithFade,
                          duration: const Duration(milliseconds: 500),
                        );

                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: MenuTile(
                          iconPath: 'assets/images/video-chat-one.png',
                          title: 'Videos',
                          bgColor: selectedIndex == 0
                              ? const Color(0xFF0D2B7C)
                              : Colors.white,
                          textColor: selectedIndex == 0
                              ? Colors.white
                              : const Color(0xFF0D2B7C),
                          arrowColor: selectedIndex == 0
                              ? Colors.white
                              : const Color(0xFF0D2B7C),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 1;
                        });
                        Constants.pageDirection = "worksheet";
                        Get.to(() => SubjectListScreen(),
                          transition: Transition.rightToLeftWithFade,
                          duration: const Duration(milliseconds: 500),
                        );

                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: MenuTile(
                          iconPath: 'assets/images/content-management-one.png',
                          title: 'E-Content',
                          bgColor: selectedIndex == 1
                              ? const Color(0xFF0D2B7C)
                              : Colors.white,
                          textColor: selectedIndex == 1
                              ? Colors.white
                              : const Color(0xFF0D2B7C),
                          arrowColor: selectedIndex == 1
                              ? Colors.white
                              : const Color(0xFF0D2B7C),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 80);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 80,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
