class ChapterModel {
  final String id;
  final String chapterName;

  ChapterModel({
    required this.id,
    required this.chapterName,
  });

  factory ChapterModel.fromJson(Map<String, dynamic> json) {
    return ChapterModel(
      id: json['id'] ?? '',
      chapterName: json['chapter_name'] ?? '',
    );
  }
}
