import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/modules/web_view/web_view_action_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends GetView<WebViewActionController> {
  const WebViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        title: const Text(
          "Pay Online",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
            color: Colors.white,
            fontFamily: "Kanit",
          ),
        ),
        centerTitle: true,
        leading: const BackButton(color: Colors.white),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          return WebViewWidget(controller: controller.webViewController);
        }),
      ),
    );
  }
}
