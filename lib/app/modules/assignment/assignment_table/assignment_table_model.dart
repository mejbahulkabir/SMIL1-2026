class AssignmentTableModel {
  final String period;
  final String subject;
  final String teacherName;
  final String classWork;
  final String homeWork;
  final String submissionDate;
  final String dateOfClass;

  AssignmentTableModel({
    required this.period,
    required this.subject,
    required this.teacherName,
    required this.classWork,
    required this.homeWork,
    required this.submissionDate,
    required this.dateOfClass,
  });

  factory AssignmentTableModel.fromJson(Map<String, dynamic> json) {
    return AssignmentTableModel(
      period: json["periods"]?.toString() ?? "",
      subject: json["subjects"]?.toString() ?? "",
      teacherName: json["teacher_name"]?.toString() ?? "",
      classWork: json["classwork"]?.toString() ?? "",
      homeWork: json["homework"]?.toString() ?? "",
      submissionDate: json["submission_date"]?.toString() ?? "",
      dateOfClass: json["date_of_class"]?.toString() ?? "",
    );
  }
}