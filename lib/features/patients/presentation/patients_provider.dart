import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../data/models/patient_model.dart';

// ---------------------------------------------------------------------------
// Seed Data
// ---------------------------------------------------------------------------
final _seedPatients = <PatientModel>[
  PatientModel(
    id: 'patient-001',
    fullName: 'Jane Doe',
    phone: '+1987654321',
    email: 'jane.doe@example.com',
    gender: 'Female',
    dob: DateTime(1990, 5, 12),
    joinedDate: DateTime.now().subtract(const Duration(days: 30)),
    isActive: true,
  ),
  PatientModel(
    id: 'patient-002',
    fullName: 'Ahmed Al-Sayed',
    phone: '+201012345678',
    email: 'ahmed.sayed@email.com',
    gender: 'Male',
    dob: DateTime(1985, 3, 22),
    joinedDate: DateTime.now().subtract(const Duration(days: 15)),
    isActive: true,
  ),
];

// ---------------------------------------------------------------------------
// Notifier — synchronous in-memory state
// ---------------------------------------------------------------------------
class PatientsNotifier extends Notifier<List<PatientModel>> {
  @override
  List<PatientModel> build() => List.from(_seedPatients);

  // ---- CREATE ----
  void addPatient(PatientModel patient) {
    final withId = patient.copyWith(id: const Uuid().v4());
    state = [...state, withId];
  }

  // ---- UPDATE ----
  void updatePatient(PatientModel updated) {
    state = [
      for (final p in state) p.id == updated.id ? updated : p,
    ];
  }

  // ---- TOGGLE ACTIVE (bidirectional) ----
  void toggleStatus(String id) {
    state = [
      for (final p in state)
        p.id == id ? p.copyWith(isActive: !p.isActive) : p,
    ];
  }
}

final patientsProvider =
    NotifierProvider<PatientsNotifier, List<PatientModel>>(PatientsNotifier.new);
