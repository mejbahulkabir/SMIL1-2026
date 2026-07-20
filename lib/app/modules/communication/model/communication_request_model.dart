class CommunicationRequest {
  String subject;
  String requestType;
  String fromDate;
  String toDate;
  String message;

  CommunicationRequest({
    required this.subject,
    required this.requestType,
    required this.fromDate,
    required this.toDate,
    required this.message,
  });

  Map<String, String> toJson(String userId) {
    return {
      'id': userId,
      'subject': subject,
      'msg': message,
      'msg_type': requestType,
      'start_date': fromDate,
      'end_date': toDate,
    };
  }
}
