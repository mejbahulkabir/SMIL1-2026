import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/api_repo.dart';
import '../../data/constant.dart';
import 'model/notice_info.dart';
import 'package:html/parser.dart' as html_parser;

class NoticeController extends GetxController {
  RxBool isLoading = false.obs;
  RxList<NoticeInfo> noticeList = <NoticeInfo>[].obs;
  RxString parsedString = ''.obs;
  var linkString = ''.obs;
  var showLink = false.obs;

  void parseHtmlString(String? htmlString) {
    final document = html_parser.parse(htmlString ?? '');
    parsedString.value = document.body?.text ?? '';
  }
  void printOnlyLink(String? htmlString) {
    showLink.value = false;
    if (htmlString == null || htmlString.isEmpty) return;

    final document = html_parser.parse(htmlString);

    final anchor = document.querySelector('a');
    final link = anchor?.attributes['href'];

    if (link != null && link.isNotEmpty) {
      showLink.value = true;
      linkString.value = link;
      print("🔗 Extracted Link: $link");
    } else {
      print("⚠️ No link found in this notice");
    }
  }


  void openYouTube(String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw "Could not launch $url";
    }
  }

  Future<void> fetchNotices() async {
    isLoading.value = true;
    const url = '${Constants.BASE_URL}get_notice/';
    final data = {
      'id': Constants.userId,
    };

    try {
      final response = await ApiService.postRequest(
        url: url,
        data: data,
        isFormUrlEncoded: true,
      );

      // Debug: full API raw response
      print("🔍 Full API response: $response");

      // Debug: status value & type
      print("📌 Status: ${response['status']}  |  Type: ${response['status']?.runtimeType}");

      if (response['status']?.toString() == '200') {
        print("✅ Success branch");
        final List<dynamic> jsonList = response['notice_details'] ?? [];
        noticeList.value = jsonList.map((e) => NoticeInfo.fromJson(e)).toList();
        print("📦 Loaded notices: ${noticeList.length}");
      } else {
        print("❌ Error branch - status was: ${response['status']}");
        Get.snackbar("Error", response['message'] ?? 'Unknown error');
      }
    } catch (e, stack) {
      print("🚨 Exception while fetching notices: $e");
      print(stack);
      Get.snackbar("Error", "Failed to load notices");
    } finally {
      isLoading.value = false;
    }
  }

}
