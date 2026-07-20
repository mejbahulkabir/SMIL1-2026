import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/modules/profile/profile_controller.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final controller = Get.put(ProfileController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.fetchStudentProfile(context);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            backgroundColor: const Color(0xFFFF4C35), // Brighter orange
            elevation: 0,
            toolbarHeight: 60,
            leading: InkWell(
              onTap: (){
                Get.back();
              },
              child: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 30,
              ),
            ),
            actions: [],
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
                              "Profile",
                              style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 22,),
                          ),
                        ),
                        ),
                        Positioned(
                          top: 50,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Container(
                              width: 100, // slightly bigger than the avatar radius
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.blue, // border color
                                  width: 4.0,          // border width
                                ),
                              ),
                              child:Obx(()=> CircleAvatar(
                                radius: 50,
                                backgroundColor: Colors.white,
                                child: ClipOval(
                                  child: (controller.studentProfile.value?.imageUrl != null &&
                                      controller.studentProfile.value!.imageUrl.trim().isNotEmpty)
                                      ? Image.network(
                                    controller.studentProfile.value!.imageUrl,
                                    width: 110,
                                    height: 110,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        'assets/images/profileimg.png',
                                        width: 110,
                                        height: 110,
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  )
                                      : Image.asset(
                                    'assets/images/profileimg.png',
                                    width: 110,
                                    height: 110,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Obx(()=>Text("${controller.student_name.value}",style: const TextStyle(
                      color: Color(0xFF15088B),
                      fontWeight: FontWeight.w500,
                      fontSize: 32,
                    fontFamily: "Kanit"))),
                    Obx(()=>Column(
                      children: [
                        const SizedBox(height: 20,),
                        _ProfileTile(image: "card.png", label: 'Student Code:', tag: controller.studentProfile.value?.studentCode ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "Vector.png", label: 'Gender:', tag: controller.studentProfile.value?.gender ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "wpf_birthday.png", label: 'Date Of Birth:', tag: controller.studentProfile.value?.dob ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "mdi_father.png", label: "Father's Name:", tag: controller.studentProfile.value?.fatherName ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "mdi_mother.png", label: "Mother's Name:", tag: controller.studentProfile.value?.motherName ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "game-icons_school-bag.png", label: 'Class:', tag: controller.studentProfile.value?.className ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "mdi_bench-back.png", label: 'Section:', tag: controller.studentProfile.value?.section ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "fluent_call-20-regular.png", label: 'Contact No:', tag: controller.studentProfile.value?.contactNo ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "jam_phone.png", label: 'Mobile No.:', tag: controller.studentProfile.value?.mobileNo ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "mdi_address-marker-outline.png", label: 'Address:', tag: controller.studentProfile.value?.address ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "mage_location-fill.png", label: 'Country:', tag: controller.studentProfile.value?.country ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "mdi_sign-real-estate.png", label: 'State:', tag: controller.studentProfile.value?.state ?? "Data Not found"),
                        const SizedBox(height: 10,),
                        _ProfileTile(image: "fluent-mdl2_city-next.png", label: 'City:', tag: controller.studentProfile.value?.city ?? "Data Not found"),
                        const SizedBox(height: 10,),
                      ],
                    ),),

                  ],
                ),
              )
            ],
          ),
        ),
        controller.loaderWidget()
      ],
    );
  }
}
class _ProfileTile extends StatefulWidget {
  final String image;
  final String label;
  final String tag;

  const _ProfileTile({
    required this.image,
    required this.label,
    required this.tag
  });

  @override
  State<_ProfileTile> createState() => _ProfileTileState();
}
class _ProfileTileState extends State<_ProfileTile> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0,right: 20.0),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      fontFamily: "Kanit"
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: 250,
                    child: Text(
                      widget.tag,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                          fontFamily: "Kanit"
                      ),
                    ),
                  ),
                ],
              ),
              Image.asset(
                'assets/images/${widget.image}',
                width: 28,
                height: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 100);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 100,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
