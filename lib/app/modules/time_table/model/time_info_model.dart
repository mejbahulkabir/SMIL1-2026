class TimeInfo {
  final String time;
  final String subject1;
  final String subject2;
  final String subject3;
  final String subject4;
  final String subject5;
  final String subject6;

  TimeInfo({
    required this.time,
    required this.subject1,
    required this.subject2,
    required this.subject3,
    required this.subject4,
    required this.subject5,
    required this.subject6,
  });

  factory TimeInfo.fromJson(Map<String, dynamic> json) {
    return TimeInfo(
      time: json['time'] ?? '',
      subject1: json['subject1'] ?? '',
      subject2: json['subject2'] ?? '',
      subject3: json['subject3'] ?? '',
      subject4: json['subject4'] ?? '',
      subject5: json['subject5'] ?? '',
      subject6: json['subject6'] ?? '',
    );
  }
}
