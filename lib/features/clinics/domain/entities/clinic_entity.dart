class PaymentConfig {
  final double examinationFee;
  final String? examinationQrCodePath;
  final double followUpFee;
  final String? followUpQrCodePath;

  const PaymentConfig({
    required this.examinationFee,
    this.examinationQrCodePath,
    required this.followUpFee,
    this.followUpQrCodePath,
  });

  PaymentConfig copyWith({
    double? examinationFee,
    String? examinationQrCodePath,
    double? followUpFee,
    String? followUpQrCodePath,
  }) {
    return PaymentConfig(
      examinationFee: examinationFee ?? this.examinationFee,
      examinationQrCodePath: examinationQrCodePath ?? this.examinationQrCodePath,
      followUpFee: followUpFee ?? this.followUpFee,
      followUpQrCodePath: followUpQrCodePath ?? this.followUpQrCodePath,
    );
  }
}

class ClinicEntity {
  final String id;
  final String doctorName;
  final String email;
  final String phone;
  final String speciality;
  final String bio;
  final String? profileImageUrl;

  final String clinicName;
  final String address;
  final double latitude;
  final double longitude;
  final String operatingHours; // e.g. "09:00 - 17:00"
  final int averageExamTimeMinutes;

  final PaymentConfig paymentConfig;

  final bool isActive;

  const ClinicEntity({
    required this.id,
    required this.doctorName,
    required this.email,
    required this.phone,
    required this.speciality,
    required this.bio,
    this.profileImageUrl,
    required this.clinicName,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.operatingHours,
    required this.averageExamTimeMinutes,
    required this.paymentConfig,
    this.isActive = true,
  });

  ClinicEntity copyWith({
    String? id,
    String? doctorName,
    String? email,
    String? phone,
    String? speciality,
    String? bio,
    String? profileImageUrl,
    String? clinicName,
    String? address,
    double? latitude,
    double? longitude,
    String? operatingHours,
    int? averageExamTimeMinutes,
    PaymentConfig? paymentConfig,
    bool? isActive,
  }) {
    return ClinicEntity(
      id: id ?? this.id,
      doctorName: doctorName ?? this.doctorName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      speciality: speciality ?? this.speciality,
      bio: bio ?? this.bio,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      clinicName: clinicName ?? this.clinicName,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      operatingHours: operatingHours ?? this.operatingHours,
      averageExamTimeMinutes: averageExamTimeMinutes ?? this.averageExamTimeMinutes,
      paymentConfig: paymentConfig ?? this.paymentConfig,
      isActive: isActive ?? this.isActive,
    );
  }
}
