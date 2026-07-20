class NotificationInfo {
  final String name;
  final String count;

  NotificationInfo({required this.name, required this.count});

  factory NotificationInfo.fromJson(Map<String, dynamic> json) {
    return NotificationInfo(
      name: json['notification_type'] ?? '',
      count: json['count'] ?? '0',
    );
  }
}
