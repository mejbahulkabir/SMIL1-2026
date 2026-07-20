class ClassWorkModel {
  final String id;
  final String subject;
  final String topic;
  final String className;
  final String dateOfClass;

  ClassWorkModel({
    required this.id,
    required this.subject,
    required this.topic,
    required this.className,
    required this.dateOfClass,
  });

  factory ClassWorkModel.fromJson(Map<String, dynamic> json) {
    return ClassWorkModel(
      id: json['id'],
      subject: json['subject'],
      topic: json['topic'],
      className: json['class_name'],
      dateOfClass: json['date_of_class'],
    );
  }
}
