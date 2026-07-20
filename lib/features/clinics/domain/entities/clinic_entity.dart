class PaymentConfig {
  final double examinationFee;
  final String? examinationQrCodePath;
  final double followUpFee;
  final String? followUpQrCodePath;

  PaymentConfig({
    required this.examinationFee,
    this.examinationQrCodePath,
    required this.followUpFee,
    this.followUpQrCodePath,
  });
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

  ClinicEntity({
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
}
