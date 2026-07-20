import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smil_flutter/app/data/constant.dart';
import 'package:smil_flutter/app/modules/videos/video_player_page.dart';
import 'live_video_controller.dart';

class LiveVideoView extends StatelessWidget {
  final LiveVideoController controller = Get.put(LiveVideoController());

   LiveVideoView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchLiveVideos(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        title: Text(
          Constants.chapterName,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
            color: Colors.white,
            fontFamily: "Kanit",
          ),
        ),
        centerTitle: true,
        leading: const BackButton(color: Colors.white),
      ),
      body: controller.obx(
            (state) => Obx(() => ListView.builder(
          itemCount: controller.liveVideoList.length,
          padding: const EdgeInsets.all(12),
          itemBuilder: (context, index) {
            final video = controller.liveVideoList[index];
            controller.getYoutubeVideoDuration(video.id,video.videoLink);
            return GestureDetector(
              onTap: () {
                Get.to(() => YouTubeVideoPlayer(videoId: video.videoLink),
                  transition: Transition.rightToLeftWithFade,
                  duration: const Duration(milliseconds: 500),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(video.videoImg),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.3),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "",
                            style: TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            video.topicName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Play Button
                    const Positioned(
                      top: 16,
                      right: 16,
                      child: CircleAvatar(
                        backgroundColor: Color(0xFFFF4C35),
                        radius: 24,
                        child: Icon(Icons.play_arrow, color: Colors.white, size: 28),
                      ),
                    ),

                    // Duration (static or dynamic)
                    Positioned(
                      bottom: 16,
                      right: 16,
                      child: Text(
                        controller.duration.value, // Optionally add video.duration if available
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),

                    // Like & Comment Icons
                    const Positioned(
                      bottom: 16,
                      left: 16,
                      child: Row(
                        children: [
                          Icon(Icons.favorite_border, color: Colors.white, size: 20),
                          SizedBox(width: 16),
                          Icon(Icons.chat_bubble_outline, color: Colors.white, size: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        )),
        onEmpty: const Center(child: Text("No videos available")),
        onError: (err) => Center(child: Text(err ?? "Error occurred")),
        onLoading: const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
