class PatientEntity {
  final String id;
  final String fullName;
  final String phone;
  final String email;
  final String gender;
  final DateTime dob;
  final DateTime joinedDate;

  PatientEntity({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.gender,
    required this.dob,
    required this.joinedDate,
  });
}
