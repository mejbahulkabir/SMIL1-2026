import 'dart:ui';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewActionController extends GetxController {
  final String url;
  final isLoading = true.obs;
  late final WebViewController webViewController;

  WebViewActionController(this.url);

  @override
  void onInit() {
    super.onInit();

    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFFFFFFF))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => isLoading.value = true,
          onPageFinished: (_) => isLoading.value = false,
          onNavigationRequest: (NavigationRequest request) async {
            final link = request.url;

            if (_isSpecialScheme(link)) {
              _handleSpecialUrl(link);
              return NavigationDecision.prevent;
            }

            // detect success or failure
            if (link.contains("success") || link.contains("status=SUCCESS")) {
              Get.back(result: "SUCCESS");
              return NavigationDecision.prevent;
            } else if (link.contains("failure") || link.contains("status=FAILURE")) {
              Get.back(result: "FAILURE");
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  bool _isSpecialScheme(String url) {
    return url.startsWith("upi://") ||
        url.startsWith("intent://") ||
        url.startsWith("tel:") ||
        url.startsWith("mailto:") ||
        url.startsWith("market:");
  }

  Future<void> _handleSpecialUrl(String url) async {
    try {
      Uri uri = Uri.parse(url);

      if (url.startsWith("upi://")) {
        print("🚀 Launching UPI intent: $url");

        // Try launching UPI link directly
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          return;
        } else {
          // Try fallback intent URL
          final intentUrl = "intent://${url.split('://').last}";
          final regex = RegExp(r'package=([a-zA-Z0-9._]+)');
          final match = regex.firstMatch(intentUrl);
          final package = match?.group(1);

          if (package != null) {
            final marketUrl = Uri.parse("market://details?id=$package");
            if (await canLaunchUrl(marketUrl)) {
              await launchUrl(marketUrl, mode: LaunchMode.externalApplication);
              return;
            }
          }

          print("⚠️ No UPI app found to handle URL: $url");
        }
        return;
      }

      if (url.startsWith("intent://")) {
        final intentUri = Uri.parse(url);
        final package = intentUri.queryParameters['package'];
        final fallback = intentUri.queryParameters['browser_fallback_url'];

        if (await canLaunchUrl(intentUri)) {
          await launchUrl(intentUri, mode: LaunchMode.externalApplication);
          return;
        }

        if (fallback != null) {
          await webViewController.loadRequest(Uri.parse(fallback));
          return;
        }

        if (package != null) {
          final marketUrl = Uri.parse("market://details?id=$package");
          if (await canLaunchUrl(marketUrl)) {
            await launchUrl(marketUrl, mode: LaunchMode.externalApplication);
          }
        }
      }
    } catch (e) {
      print("❌ Error handling UPI URL: $e");
    }
  }


}
