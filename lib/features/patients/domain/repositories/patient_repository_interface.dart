import '../entities/patient_entity.dart';

abstract class IPatientRepository {
  Future<List<PatientEntity>> getPatients();
  Future<PatientEntity> getPatientById(String id);
  Future<void> createPatient(PatientEntity patient);
  Future<void> updatePatient(PatientEntity patient);
}
