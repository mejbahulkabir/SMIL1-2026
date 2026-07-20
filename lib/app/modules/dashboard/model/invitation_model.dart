class InvitationModel {
  final String status;
  final String message;
  final String invitaionDetailsUrl;
  final String invitaionType;

  InvitationModel({
    required this.status,
    required this.message,
    required this.invitaionDetailsUrl,
    required this.invitaionType,
  });

  factory InvitationModel.fromJson(Map<String, dynamic> json) {
    return InvitationModel(
      status: json['status'],
      message: json['message'],
      invitaionDetailsUrl: json['invitaion_details'],
      invitaionType: json['invitaion_type'],
    );
  }
}
