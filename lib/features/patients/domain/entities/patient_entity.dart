class PatientEntity {
  final String id;
  final String fullName;
  final String phone;
  final String email;
  final String gender;
  final DateTime dob;
  final DateTime joinedDate;
  final bool isActive; // NEW: required for block/unblock functionality

  const PatientEntity({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.gender,
    required this.dob,
    required this.joinedDate,
    this.isActive = true,
  });

  PatientEntity copyWith({
    String? id,
    String? fullName,
    String? phone,
    String? email,
    String? gender,
    DateTime? dob,
    DateTime? joinedDate,
    bool? isActive,
  }) {
    return PatientEntity(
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
