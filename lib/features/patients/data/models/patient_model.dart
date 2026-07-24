import '../../domain/entities/patient_entity.dart';

class PatientModel extends PatientEntity {
  const PatientModel({
    required super.id,
    required super.fullName,
    required super.phone,
    required super.email,
    required super.gender,
    required super.dob,
    required super.joinedDate,
    super.isActive = true,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      gender: json['gender'] as String,
      dob: DateTime.parse(json['dob'] as String),
      joinedDate: DateTime.parse(json['joined_date'] as String),
      isActive: json['is_active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'phone': phone,
      'email': email,
      'gender': gender,
      'dob': dob.toIso8601String(),
      'joined_date': joinedDate.toIso8601String(),
      'is_active': isActive,
    };
  }

  @override
  PatientModel copyWith({
    String? id,
    String? fullName,
    String? phone,
    String? email,
    String? gender,
    DateTime? dob,
    DateTime? joinedDate,
    bool? isActive,
  }) {
    return PatientModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      dob: dob ?? this.dob,
      joinedDate: joinedDate ?? this.joinedDate,
      isActive: isActive ?? this.isActive,
    );
  }
}
