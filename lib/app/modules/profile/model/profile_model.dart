class StudentProfileModel {
  final String studentCode;
  final String gender;
  final String dob;
  final String fatherName;
  final String motherName;
  final String className;
  final String section;
  final String contactNo;
  final String mobileNo;
  final String address;
  final String country;
  final String state;
  final String city;
  final String imageUrl;

  StudentProfileModel({
    required this.studentCode,
    required this.gender,
    required this.dob,
    required this.fatherName,
    required this.motherName,
    required this.className,
    required this.section,
    required this.contactNo,
    required this.mobileNo,
    required this.address,
    required this.country,
    required this.state,
    required this.city,
    required this.imageUrl,
  });

  factory StudentProfileModel.fromJson(Map<String, dynamic> json) {
    return StudentProfileModel(
      studentCode: json['student_code'] ?? '',
      gender: json['gender'] ?? '',
      dob: json['date_of_birth'] ?? '',
      fatherName: json['father_name'] ?? '',
      motherName: json['mother_name'] ?? '',
      className: json['class_or_year'] ?? '',
      section: json['section'] ?? '',
      contactNo: json['mobile_number'] ?? '',
      mobileNo: json['second_mobile_number'] ?? '',
      address: json['permanent_address'] ?? '',
      country: json['country'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      imageUrl: json['image_url'] ?? '',
    );
  }
}
