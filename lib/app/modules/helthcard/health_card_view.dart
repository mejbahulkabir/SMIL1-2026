import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'health_card_controller.dart';
import 'health_card_tile.dart';

class HealthCardView extends StatelessWidget {
  final controller = Get.put(HealthCardController());

  HealthCardView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchHealthCardDetails(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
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
          Column(
            children: [
              Stack(
                children: [
                  ClipPath(
                    clipper: BottomCurveClipper(),
                    child: Container(
                      height: 200,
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
                    top: 10,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Health Card',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w400,
                                fontSize: 23,
                                fontFamily: 'Jua',
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),

              Container(

                child: controller.obx(
                      (_) => HealthCardTile(model: controller.healthCard.value!),
                  onLoading: const Center(child: CircularProgressIndicator()),
                  onEmpty: const Center(child: Text("No Health Card Found")),
                  onError: (err) => Center(child: Text(err ?? "Something went wrong")),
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
    path.lineTo(0, size.height - 90);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 90,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}