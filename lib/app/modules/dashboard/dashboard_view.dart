import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:smil_flutter/app/modules/helthcard/health_card_view.dart';
import 'package:smil_flutter/app/modules/profile/profile_view.dart';

import '../../../in_app_update_screen.dart';
import '../../data/constant.dart';
import '../../data/shared_preferences.dart';
import '../attendance/attendance_view.dart';
import '../communication/communication_view.dart';
import '../login/login_controller.dart';
import '../notice/notice_view.dart';
import '../pdf/pdf_view_screen.dart';
import '../result/result_view.dart';
import '../time_table/time_table_view.dart';
import '../web_view/web_view_controller.dart';
import 'dashboard_controller.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final controller= Get.find<DashboardController>();
  final controllerLogIn=Get.put(LoginController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    storeUserDetails();
    controller.fetchInvitation();
    checkForUpdate();
    requestStoragePermission();
  }
  void checkForUpdate() async {
    try {
      AppUpdateInfo updateInfo = await InAppUpdate.checkForUpdate();
      if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
        // Show your update screen
        Get.to(const InAppUpdateScreen());
      }
    } catch (e) {
      print(e);
    }
  }
  Future<void> storeUserDetails() async{
    Constants.profileName  = SharedPrefsHelper.getString("PROFILENAME") ?? "";
    Constants.userId       = SharedPrefsHelper.getString("USERID") ?? "";
    Constants.userId       = SharedPrefsHelper.getString("KEY_STUDENT_ID") ?? "";
    Constants.userRole     = SharedPrefsHelper.getString("KEY_USER_ROLE") ?? "";
    Constants.profileName  = SharedPrefsHelper.getString("KEY_PROFILE_NAME") ?? "";
    Constants.phoneNo      = SharedPrefsHelper.getString("KEY_PHONE_NO") ?? "";
    Constants.userRating   = SharedPrefsHelper.getString("KEY_USER_RATING") ?? "";
    Constants.classs       = SharedPrefsHelper.getString("KEY_CLASSS") ?? "";
    Constants.section      = SharedPrefsHelper.getString("KEY_SECTION") ?? "";

  }
  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      if (await Permission.storage.request().isGranted) {
        print("Check 1 - Legacy storage granted");
        return true;
      }

      if (await Permission.manageExternalStorage.isGranted) {
        print("Check 2 - Manage external storage already granted");
        return true;
      }

      if (await Permission.manageExternalStorage.request().isGranted) {
        print("Check 2 - Manage external storage granted after request");
        return true;
      }

      print("Check 3 - Permission denied");
      return false;
    }

    // iOS & others don’t need storage permission
    return true;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFFF8C1A), // Top color (e.g., Orange)
                Color(0xFFFF4C35), // Bottom color (e.g., Yellowish orange)
              ],
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const SizedBox(
                height: 80,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Image.asset(
                        'assets/images/logo-icon.png',
                        height: 73,
                        width: 78,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          Constants.classs,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 20,
                              fontFamily: 'Jua'),
                        ),
                        Text(
                          Constants.profileName,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 20,
                              fontFamily: 'Jua'),
                        ),
                      ],
                    ),
                    const Spacer(),
                     Padding(
                      padding: const EdgeInsets.only(bottom: 60.0, right: 10),
                      child: InkWell(
                        onTap: (){
                          Get.back();
                        },
                          child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 30,
                      )),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              ListTile(
                  leading: Image.asset(
                    'assets/images/vectorx.png',
                    height: 28,
                    width: 28,
                  ),
                  title: const Text(
                    'Profile',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        fontFamily: 'Jua'),
                  ),
                  onTap: () {
                    Get.to(() => ProfileView(),
                      transition: Transition.rightToLeftWithFade,
                      duration: const Duration(milliseconds: 500),
                    );
                  }),
              ListTile(
                  leading: Image.asset(
                    'assets/images/Group.png',
                    height: 28,
                    width: 28,
                  ),
                  title: const Text(
                    'Health Card',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        fontFamily: 'Jua'),
                  ),
                  onTap: () {
                    Get.to(() => HealthCardView(),
                      transition: Transition.rightToLeftWithFade,
                      duration: const Duration(milliseconds: 500),
                    );
                  }),
              ListTile(
                  leading: Image.asset(
                    'assets/images/icon-park-outline_communication.png',
                    height: 28,
                    width: 28,
                  ),
                  title: const Text(
                    'Communication',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        fontFamily: 'Jua'),
                  ),
                  onTap: () {
                    Get.to(() => CommunicationView(),
                      transition: Transition.rightToLeftWithFade,
                      duration: const Duration(milliseconds: 500),
                    );
                  }),
              ListTile(
                  leading: Image.asset(
                    'assets/images/solar_gallery-broken.png',
                    height: 28,
                    width: 28,
                  ),
                  title: const Text(
                    'Gallery',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        fontFamily: 'Jua'),
                  ),
                  onTap: () {}),
              ListTile(
                  leading: Image.asset(
                    'assets/images/solar_share-outline.png',
                    height: 28,
                    width: 28,
                  ),
                  title: const Text(
                    'Share',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        fontFamily: 'Jua'),
                  ),
                  onTap: () {}),
              ListTile(
                  leading: Image.asset(
                    'assets/images/ix_hard-reset.png',
                    height: 28,
                    width: 28,
                  ),
                  title: Text(
                    'Reset',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        fontFamily: 'Jua'),
                  ),
                  onTap: () {}),
              ListTile(
                  leading: Image.asset(
                    'assets/images/hugeicons_security-lock.png',
                    height: 28,
                    width: 28,
                  ),
                  title: const Text(
                    'Privacy & Policy',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        fontFamily: 'Jua'),
                  ),
                  onTap: () {}),
              const Padding(
                padding: EdgeInsets.all(20.0),
                child: Divider(
                  color: Colors.white,
                  thickness: 1, // You can increase this for bolder lines
                ),
              ),
              ListTile(
                  leading: Image.asset(
                    'assets/images/basil_logout-outline.png',
                    height: 28,
                    width: 28,
                  ),
                  title: const Text(
                    'Logout',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        fontFamily: 'Jua'),
                  ),
                  onTap: () async {
                    await SharedPrefsHelper.clearAll();
                    Get.offAllNamed('/login');
                  }),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        elevation: 0,
        toolbarHeight: 60,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: Image.asset(
              'assets/images/nabdraw_icon.png',
              fit: BoxFit.contain,
              width: 34,
              height: 34,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
            child: InkWell(
              onTap: () {
                Get.toNamed("/notificationPage");
              },

              child: const Icon(
                Icons.notifications_none_rounded,
                color: Colors.white,
                size: 31,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
            child: InkWell(
              onTap: () {
                controllerLogIn.switchUser(Constants.userId,Constants.firebaseToken,Constants.userRole);
              },
              child: Image.asset(
                'assets/images/switch-cource.png',
                fit: BoxFit.contain,
                width: 31,
                height: 31,
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 6),
            child: InkWell(
              onTap: () {},
              child: Image.asset(
                'assets/images/mingcute_dots-line.png',
                fit: BoxFit.contain,
                width: 37,
                height: 37,
                color: Colors.white,
              ),
            ),
          ),
        ],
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
          SingleChildScrollView(
            child: Column(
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
                                text: 'Welcome to\n',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 32,
                                  fontFamily: 'Jua',
                                ),
                              ),
                              TextSpan(
                                text: 'Sudhir Memorial Institute Liluah',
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
                Padding(
                  padding: const EdgeInsets.all(17.0),
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _DashboardTile(
                          image: "kyc.png", label: 'Profile', onTap: () {
                            Get.toNamed("/profile");
                      }),
                      _DashboardTile(
                          image: "tap-to-pay.png",
                          label: 'Pay Online',
                          onTap: () {
                            Get.put(PayOnlineController()).fetchPayOnlineUrl(context);

                          }),
                      _DashboardTile(
                          image: "online-learning.png",
                          label: 'Online Support',
                          onTap: () {
                            Get.toNamed('/online-support');
                          }),
                      _DashboardTile(
                          image: "write.png",
                          label: 'Assignment',
                          onTap: () {
                            Get.toNamed('/assignment');
                          }),
                      _DashboardTile(
                          image: "attendance.png",
                          label: 'Attendance',
                          onTap: () {
                            Get.to(() => AttendanceView(),
                              transition: Transition.rightToLeftWithFade,
                              duration: const Duration(milliseconds: 500),
                            );
                          }),
                      _DashboardTile(
                          image: "study-time.png",
                          label: 'Time Table',
                          onTap: () {
                            Get.to(() => TimeTableView(),
                              transition: Transition.rightToLeftWithFade,
                              duration: const Duration(milliseconds: 500),
                            );
                          }),
                      _DashboardTile(
                          image: "board.png", label: 'Notice', onTap: () {
                            Get.to(() => NoticeScreen(),
                              transition: Transition.rightToLeftWithFade,
                              duration: const Duration(milliseconds: 500),
                            );
                      }),
                      _DashboardTile(
                          image: "post-it.png",
                          label: 'Bulletins',
                          onTap: () {}),
                      _DashboardTile(
                          image: "list.png", label: 'Syllabus', onTap: () {
                            controller.fetchSyllabusPdf(context);
                       // Get.to(const PdfViewScreen(url: "http://www.primers.co.in/snrmemorialtrust/uploads/syllabus_upload/1744372540909.pdf", date: "", chapterName: "Syllabus",));
                      }),
                      _DashboardTile(
                          image: "academic_calender.png", label: 'Academic Calendar', onTap: () {
                        controller.fetchAcademicCalendarPdf(context);
                        // Get.to(const PdfViewScreen(url: "http://www.primers.co.in/snrmemorialtrust/uploads/syllabus_upload/1744372540909.pdf", date: "", chapterName: "Syllabus",));
                      }),
                      _DashboardTile(
                          image: "exam-time.png",
                          label: 'Classroom Exam',
                          onTap: () {}),
                      _DashboardTile(
                          image: "online-test.png",
                          label: 'Online Test',
                          onTap: () {}),
                      _DashboardTile(
                          image: "exam.png",
                          label: 'Examination',
                          onTap: () {}),
                      _DashboardTile(
                          image: "exam_one.png",
                          label: 'Results',
                          onTap: () {
                            Get.to(() => ResultView(),
                              transition: Transition.rightToLeftWithFade,
                              duration: const Duration(milliseconds: 500),
                            );
                          }),
                      _DashboardTile(
                          image: "doctors.png",
                          label: 'Communication',
                          onTap: () {
                            Get.to(() => CommunicationView(),
                              transition: Transition.rightToLeftWithFade,
                              duration: const Duration(milliseconds: 500),
                            );
                          }),
                      _DashboardTile(
                          image: "bus.png",
                          label: 'Transportation',
                          onTap: () {}),
                      _DashboardTile(
                          image: "meeting.png", label: 'PTM', onTap: () {}),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardTile extends StatefulWidget {
  final String image;
  final String label;
  final VoidCallback onTap;

  const _DashboardTile({
    required this.image,
    required this.label,
    required this.onTap,
    super.key,
  });

  @override
  State<_DashboardTile> createState() => _DashboardTileState();
}

class _DashboardTileState extends State<_DashboardTile> {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails details) {
    setState(() {
      _isPressed = true;
    });
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() {
      _isPressed = false;
    });
    widget.onTap(); // Trigger onTap after release
  }

  void _handleTapCancel() {
    setState(() {
      _isPressed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 151,
        height: 141,
        decoration: BoxDecoration(
          color: _isPressed ? const Color(0xFF103696) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 4, offset: Offset(2, 2)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/${widget.image}',
              width: 70,
              height: 70,
            ),
            const SizedBox(height: 12),
            Text(
              widget.label,
              style: TextStyle(
                color: _isPressed ? Colors.white : const Color(0xFF103696),
                fontWeight: FontWeight.w500,
                fontSize: 16,
                fontFamily: 'Kanit',
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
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
