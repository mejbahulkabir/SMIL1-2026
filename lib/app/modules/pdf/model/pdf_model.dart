class PdfModel {
  final String id;
  final String chapterName;
  final String worksheetUrl;
  final String createdDate;

  PdfModel({
    required this.id,
    required this.chapterName,
    required this.worksheetUrl,
    required this.createdDate,
  });

  factory PdfModel.fromJson(Map<String, dynamic> json) {
    return PdfModel(
      id: json['id'] ?? '',
      chapterName: json['chapter_name'] ?? '',
      worksheetUrl: json['worksheet_url'] ?? '',
      createdDate: json['created_date'] ?? '',
    );
  }
}
