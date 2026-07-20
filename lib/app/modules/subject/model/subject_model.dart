class SubjectModel {
  final String id;
  final String subjectName;
  final String classOrYear;
  final String createdDate;
  final String modifiedDate;

  SubjectModel({
    required this.id,
    required this.subjectName,
    required this.classOrYear,
    required this.createdDate,
    required this.modifiedDate,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      id: json['id'],
      subjectName: json['subject_name'],
      classOrYear: json['class_or_year'],
      createdDate: json['created_date'],
      modifiedDate: json['modified_date'],
    );
  }
}
