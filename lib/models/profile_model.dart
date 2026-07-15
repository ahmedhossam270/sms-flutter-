class ProfileModel {
  final int studentId;
  final String fullName;
  final String email;
  final int? phoneNumber;
  final int? nationalId;
  final String birthDate;
  final String governorate;
  final String placeOfBirth;
  final String className;
  final String gradeName;
  final String profileImage;

  ProfileModel({
    required this.studentId,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.nationalId,
    required this.birthDate,
    required this.governorate,
    required this.placeOfBirth,
    required this.className,
    required this.gradeName,
    required this.profileImage,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      studentId: json["studentId"] ?? 0,
      fullName: json["fullName"] ?? "",
      email: json["email"] ?? "",
      phoneNumber: json["phoneNumber"],
      nationalId: json["nationalId"],
      birthDate: json["birthDate"] ?? "",
      governorate: json["governorate"] ?? "",
      placeOfBirth: json["placeOfBirth"] ?? "",
      className: json["className"] ?? "",
      gradeName: json["gradeName"] ?? "",
      profileImage: json["profileImage"] ?? "",
    );
  }
}                                