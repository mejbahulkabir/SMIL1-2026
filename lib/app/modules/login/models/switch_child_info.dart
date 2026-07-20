class SwitchChildInfo {
  final String studentCode;
  final String firstName;
  final String lastName;
  final String studentId;
  final String userRating;
  final String classYear;
  final String section;

  SwitchChildInfo({
    required this.studentCode,
    required this.firstName,
    required this.lastName,
    required this.studentId,
    required this.userRating,
    required this.classYear,
    required this.section,
  });

  factory SwitchChildInfo.fromJson(Map<String, dynamic> json) {
    return SwitchChildInfo(
      studentCode: json['student_code'],
      firstName: json['First_Name'],
      lastName: json['Last_Name'],
      studentId: json['Student_id'],
      userRating: json['usr_rating'],
      classYear: json['class_or_year'],
      section: json['section'],
    );
  }
}
