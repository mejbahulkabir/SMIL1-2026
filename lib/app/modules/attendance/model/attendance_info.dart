class AttendanceInfo {
  final String id;
  final String stdId;
  final String status;
  final String date;
  final String lateReason;

  AttendanceInfo({
    required this.id,
    required this.stdId,
    required this.status,
    required this.date,
    required this.lateReason,
  });

  factory AttendanceInfo.fromJson(Map<String, dynamic> json) {
    return AttendanceInfo(
      id: json['id'],
      stdId: json['std_id'],
      status: json['attendence_status'],
      date: json['date'],
      lateReason: json['late_reason'],
    );
  }
}
