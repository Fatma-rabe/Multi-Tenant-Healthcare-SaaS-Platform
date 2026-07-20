import '../../domain/entities/patient_entity.dart';

class PatientModel extends PatientEntity {
  PatientModel({
    required super.id,
    required super.fullName,
    required super.phone,
    required super.email,
    required super.gender,
    required super.dob,
    required super.joinedDate,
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
    };
  }
}
