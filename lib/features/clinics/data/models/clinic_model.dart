import '../../domain/entities/clinic_entity.dart';

class PaymentConfigModel extends PaymentConfig {
  const PaymentConfigModel({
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

  @override
  PaymentConfigModel copyWith({
    double? examinationFee,
    String? examinationQrCodePath,
    double? followUpFee,
    String? followUpQrCodePath,
  }) {
    return PaymentConfigModel(
      examinationFee: examinationFee ?? this.examinationFee,
      examinationQrCodePath: examinationQrCodePath ?? this.examinationQrCodePath,
      followUpFee: followUpFee ?? this.followUpFee,
      followUpQrCodePath: followUpQrCodePath ?? this.followUpQrCodePath,
    );
  }
}

class ClinicModel extends ClinicEntity {
  const ClinicModel({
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
      paymentConfig: PaymentConfigModel.fromJson(
          json['payment_config'] as Map<String, dynamic>),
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

  /// Returns a new [ClinicModel] with updated fields.
  @override
  ClinicModel copyWith({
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
    return ClinicModel(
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
      averageExamTimeMinutes:
          averageExamTimeMinutes ?? this.averageExamTimeMinutes,
      paymentConfig: (paymentConfig as PaymentConfigModel?) ??
          (this.paymentConfig as PaymentConfigModel),
      isActive: isActive ?? this.isActive,
    );
  }
}
