class HomeWorkModel {
  final String subject;
  final String topic;
  final String homeWorkClass;
  final String assignDate;
  final String submitDate;

  HomeWorkModel({
    required this.subject,
    required this.topic,
    required this.homeWorkClass,
    required this.assignDate,
    required this.submitDate,
  });

  factory HomeWorkModel.fromJson(Map<String, dynamic> json) {
    return HomeWorkModel(
      subject: json['subject'] ?? '',
      topic: json['topic'] ?? '',
      homeWorkClass: json['class_name'] ?? '',
      assignDate: json['date_of_class'] ?? '',
      submitDate: json['complete_date'] ?? '',
    );
  }
}
