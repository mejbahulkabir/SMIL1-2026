import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../pdf/pdf_view_screen.dart';
import '../videos/video_player_page.dart';
import 'model/notice_info.dart';
import 'notice_controller.dart';

class NoticeScreen extends StatelessWidget {
  final NoticeController controller = Get.put(NoticeController());

  NoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchNotices();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        title: const Text(
          "Notice",
          style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 22,
              color: Colors.white,
              fontFamily: "Kanit"),
        ),
        centerTitle: true,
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
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.noticeList.length,
              itemBuilder: (context, index) {
                final NoticeInfo notice = controller.noticeList[index];
                if (notice.noticeType == '1') {
                  controller.parseHtmlString(notice.notice);
                  controller.printOnlyLink(notice.notice);
                }
                DateTime date = DateTime.parse(notice.noticeDate);
                String formattedDate = DateFormat('dd-MM-yyyy').format(date);

                return InkWell(
                  onTap: () async {
                    if (notice.noticeType == "2") {
                      Get.to(
                        () => PdfViewScreen(
                          url: notice.noticePdf,
                          date: notice.noticeDate,
                          chapterName: notice.noticeSubject, noticeForm: notice.noticeForm, isDownloade: false,
                        ),
                        transition: Transition.rightToLeftWithFade,
                        duration: const Duration(milliseconds: 500),
                      );
                    } else if (notice.noticeType == "5") {
                      print("Check Link::=> ${notice.noticeVideo}");
                      controller.openYouTube(notice.noticeVideo.toString());
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 5,
                          color: Colors.grey,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 5.0, right: 5, left: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(
                                  notice.noticeSubject,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.red,
                                    fontFamily: "Jua",
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    formattedDate.toString(),
                                    style: const TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: "Jua",
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Image.asset(
                                    'assets/images/marker.png',
                                    height: 28,
                                    width: 28,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        notice.noticeType == "2"
                            ? Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFEDED),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: const [
                                    BoxShadow(
                                      blurRadius: 5,
                                      color: Colors.grey,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 8.0,
                                          right: 8,
                                          top: 15,
                                          bottom: 15),
                                      child: Image.asset(
                                        'assets/images/pdf.png',
                                        height: 40,
                                        width: 32,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "notice.pdf",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: "Jua",
                                                fontSize: 16),
                                          ),
                                          Text(
                                            notice.noticeForm,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: "Jua",
                                                fontSize: 16),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              )
                            : notice.noticeType == "5"
                                ? Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFEDED),
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: const [
                                        BoxShadow(
                                          blurRadius: 5,
                                          color: Colors.grey,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 8.0,
                                              right: 8,
                                              top: 15,
                                              bottom: 15),
                                          child: Image.asset(
                                            'assets/images/video-chat.png',
                                            height: 40,
                                            width: 32,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        const Expanded(
                                          child: Text(
                                            "View Video",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: "Jua",
                                                fontSize: 16),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                : Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFEDED),
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: const [
                                        BoxShadow(
                                          blurRadius: 5,
                                          color: Colors.grey,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Html(
                                      data:
                                          notice.notice,
                                      style: {
                                        "p": Style(
                                          fontSize: FontSize(16),
                                          fontFamily: "Jua",
                                          color: Colors.black,
                                        ),
                                        "a": Style(
                                          color: Colors.blue,
                                          textDecoration:
                                              TextDecoration.underline,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      },
                                      onLinkTap: (url, _, __) async {
                                        if (url != null) {
                                          final uri = Uri.parse(url);
                                          if (await canLaunchUrl(uri)) {
                                            await launchUrl(
                                              uri,
                                              mode: LaunchMode
                                                  .externalApplication,
                                            );
                                          }
                                        }
                                      },
                                    ),
                                  ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );
      }),
    );
  }
}
