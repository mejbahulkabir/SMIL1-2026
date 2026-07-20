import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'login_controller.dart';

class LoginView extends StatefulWidget {
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final controller=Get.put(LoginController());
  bool _isPasswordVisible = false;
  @override
  void initState() {
    super.initState();
    // Removed getAndStoreFirebaseToken() - it's handled in LoginController after Firebase init
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: Stack(
            children: [
              // Background color + transparent image
              Container(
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

              // Foreground content (login UI)
              SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 18.0,right: 18.0,top: 18.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 40),
                        Center(
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 50,
                                backgroundColor: Colors.white,
                                child: Image.asset(
                                  'assets/images/logo-icon.png',
                                  height: 80,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'SUDHIR MEMORIAL INSTITUTE\nLILUAH',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24,
                                  letterSpacing: 1.2,
                                  fontFamily:'Jua'
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Phone No.",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 17,color: Colors.white),),
                                  const SizedBox(height: 5,),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.5), // Shadow color
                                          blurRadius: 8,                         // Soften the shadow
                                          offset: Offset(0, 4),                  // Offset in X and Y
                                        ),
                                      ],
                                    ),
                                    child:Obx(()=> TextField(
                                      controller: controller.userNameController.value,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        prefixIcon: const Icon(Icons.phone_android, color: Color(0xFFFF8008)),
                                        hintText: 'Enter Your Phone No.',
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(16),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                    ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  const Text("Password",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 17,color: Colors.white),),
                                  const SizedBox(height: 5,),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.5), // Shadow color
                                          blurRadius: 8,                         // Soften the shadow
                                          offset: Offset(0, 4),                  // Offset in X and Y
                                        ),
                                      ],
                                    ),
                                    child: Obx(()=>TextField(
                                      controller: controller.passwordController.value,
                                      obscureText: !_isPasswordVisible,
                                      decoration: InputDecoration(
                                        prefixIcon: const Icon(Icons.vpn_key, color: Color(0xFFFF8008)),
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                            color: const Color(0xFFFF8008),
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              _isPasswordVisible = !_isPasswordVisible;
                                            });
                                          },
                                        ),
                                        hintText: 'Enter Your Password',
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(16),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                    ),)
                                  ),
                                  const SizedBox(height: 30),
                                ],
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5), // Shadow color
                                      blurRadius: 8,                         // Soften the shadow
                                      offset: const Offset(0, 4),                  // Offset in X and Y
                                    ),
                                  ],
                                ),
                                width: 180,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.yellow,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  onPressed: () {
                                    controller.fetchLogin(context);
                                  },
                                  child: const Text(
                                    'Sign In',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              GestureDetector(
                                onTap: () {
                                  // Handle Privacy and Policy tap
                                },
                                child: const Text(
                                  'Privacy and Policy',
                                  style: TextStyle(
                                    color: Color(0xFF0026A0),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 20,
                                    fontFamily: "Jua"
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'SNR Memorial Trust. All Right Reserved',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Jua',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        controller.loaderWidget()
      ],
    );
  }
}
