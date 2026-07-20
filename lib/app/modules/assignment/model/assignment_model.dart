class AssignmentModel {
  final String dateOfClass;
  final String className;
  final String section;
  final String classWork;
  final String homeWork;

  AssignmentModel({
    required this.dateOfClass,
    required this.className,
    required this.section,
    required this.classWork,
    required this.homeWork,
  });

  factory AssignmentModel.fromJson(Map<String, dynamic> json) {
    String classWorkUrl = '';
    String homeWorkUrl = '';

    if (json['classwork'] is List &&
        (json['classwork'] as List).isNotEmpty) {
      classWorkUrl = json['classwork'][0]?.toString() ?? '';
    } else {
      classWorkUrl = json['classwork']?.toString() ?? '';
    }

    if (json['homework'] is List &&
        (json['homework'] as List).isNotEmpty) {
      homeWorkUrl = json['homework'][0]?.toString() ?? '';
    } else {
      homeWorkUrl = json['homework']?.toString() ?? '';
    }

    return AssignmentModel(
      dateOfClass: json['date_of_class']?.toString() ?? '',
      className: json['class_name']?.toString() ?? '',
      section: json['section']?.toString() ?? '',
      classWork: classWorkUrl,
      homeWork: homeWorkUrl,
    );
  }
}