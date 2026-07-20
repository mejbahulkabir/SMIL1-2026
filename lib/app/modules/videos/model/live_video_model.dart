class LiveVideo {
  final String id;
  final String topicName;
  final String videoImg;
  final String videoLink;

  LiveVideo({
    required this.id,
    required this.topicName,
    required this.videoImg,
    required this.videoLink,
  });

  factory LiveVideo.fromJson(Map<String, dynamic> json) {
    final fullUrl = json['video_link'];
    final shortUrl = fullUrl.replaceAll("https://www.youtube.com/watch?v=", "");
    return LiveVideo(
      id: json['id'],
      topicName: json['topic_name'],
      videoImg: json['video_img'],
      videoLink: shortUrl,
    );
  }
}
