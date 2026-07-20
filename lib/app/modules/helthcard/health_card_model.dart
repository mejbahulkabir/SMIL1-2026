class HealthCardModel {
  final String cardNo;
  final String studentName;
  final String address;
  final String imageUrl;
  final String validFrom;
  final String validTo;

  HealthCardModel({
    required this.cardNo,
    required this.studentName,
    required this.address,
    required this.imageUrl,
    required this.validFrom,
    required this.validTo,
  });

  factory HealthCardModel.fromJson(Map<String, dynamic> json) {
    return HealthCardModel(
      cardNo: json['card_no'],
      studentName: json['student_name'],
      address: json['address'],
      imageUrl: json['image_url'],
      validFrom: json['card_valid_frm'],
      validTo: json['card_valid_to'],
    );
  }
}
