import '../../domain/entities/patient_entity.dart';
import '../../domain/repositories/patient_repository_interface.dart';
import '../models/patient_model.dart';
import 'package:uuid/uuid.dart';

class MockPatientRepository implements IPatientRepository {
  final List<PatientModel> _mockPatients = [
    PatientModel(
      id: '1',
      fullName: 'Jane Doe',
      phone: '+1987654321',
      email: 'jane.doe@example.com',
      gender: 'Female',
      dob: DateTime(1990, 5, 12),
      joinedDate: DateTime.now().subtract(const Duration(days: 30)),
    ),
  ];

  @override
  Future<void> createPatient(PatientEntity patient) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final newPatient = PatientModel(
      id: const Uuid().v4(),
      fullName: patient.fullName,
      phone: patient.phone,
      email: patient.email,
      gender: patient.gender,
      dob: patient.dob,
      joinedDate: DateTime.now(),
    );
    _mockPatients.add(newPatient);
  }

  @override
  Future<PatientEntity> getPatientById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockPatients.firstWhere((p) => p.id == id);
  }

  @override
  Future<List<PatientEntity>> getPatients() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List.from(_mockPatients);
  }

  @override
  Future<void> updatePatient(PatientEntity patient) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _mockPatients.indexWhere((p) => p.id == patient.id);
    if (index != -1) {
      _mockPatients[index] = patient as PatientModel;
    }
  }
}
