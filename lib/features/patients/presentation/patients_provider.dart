import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/entities/patient_entity.dart';
import '../data/repositories/mock_patient_repository.dart';

final patientRepositoryProvider = Provider((ref) => MockPatientRepository());

class PatientsNotifier extends AsyncNotifier<List<PatientEntity>> {
  @override
  Future<List<PatientEntity>> build() async {
    return ref.read(patientRepositoryProvider).getPatients();
  }

  Future<void> addPatient(PatientEntity patient) async {
    state = const AsyncLoading();
    await ref.read(patientRepositoryProvider).createPatient(patient);
    state = await AsyncValue.guard(() => ref.read(patientRepositoryProvider).getPatients());
  }
}

final patientsProvider = AsyncNotifierProvider<PatientsNotifier, List<PatientEntity>>(PatientsNotifier.new);
