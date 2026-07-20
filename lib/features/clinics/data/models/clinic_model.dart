import '../../domain/entities/clinic_entity.dart';

class PaymentConfigModel extends PaymentConfig {
  PaymentConfigModel({
    required super.examinationFee,
    super.examinationQrCodePath,
    required super.followUpFee,
    super.followUpQrCodePath,
  });

  factory PaymentConfigModel.fromJson(Map<String, dynamic> json) {
    return PaymentConfigModel(
      examinationFee: (json['examination_fee'] as num).toDouble(),
      examinationQrCodePath: json['examination_qr_code_path'] as String?,
      followUpFee: (json['follow_up_fee'] as num).toDouble(),
      followUpQrCodePath: json['follow_up_qr_code_path'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'examination_fee': examinationFee,
      'examination_qr_code_path': examinationQrCodePath,
      'follow_up_fee': followUpFee,
      'follow_up_qr_code_path': followUpQrCodePath,
    };
  }
}

class ClinicModel extends ClinicEntity {
  ClinicModel({
    required super.id,
    required super.doctorName,
    required super.email,
    required super.phone,
    required super.speciality,
    required super.bio,
    super.profileImageUrl,
    required super.clinicName,
    required super.address,
    required super.latitude,
    required super.longitude,
    required super.operatingHours,
    required super.averageExamTimeMinutes,
    required PaymentConfigModel super.paymentConfig,
    super.isActive = true,
  });

  factory ClinicModel.fromJson(Map<String, dynamic> json) {
    return ClinicModel(
      id: json['id'] as String,
      doctorName: json['doctor_name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      speciality: json['speciality'] as String,
      bio: json['bio'] as String,
      profileImageUrl: json['profile_image_url'] as String?,
      clinicName: json['clinic_name'] as String,
      address: json['address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      operatingHours: json['operating_hours'] as String,
      averageExamTimeMinutes: json['average_exam_time_minutes'] as int,
      paymentConfig: PaymentConfigModel.fromJson(json['payment_config'] as Map<String, dynamic>),
      isActive: json['is_active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'doctor_name': doctorName,
      'email': email,
      'phone': phone,
      'speciality': speciality,
      'bio': bio,
      'profile_image_url': profileImageUrl,
      'clinic_name': clinicName,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'operating_hours': operatingHours,
      'average_exam_time_minutes': averageExamTimeMinutes,
      'payment_config': (paymentConfig as PaymentConfigModel).toJson(),
      'is_active': isActive,
    };
  }
}
