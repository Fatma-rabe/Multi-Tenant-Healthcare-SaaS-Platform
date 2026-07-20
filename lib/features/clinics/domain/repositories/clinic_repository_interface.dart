import '../entities/clinic_entity.dart';

abstract class IClinicRepository {
  Future<List<ClinicEntity>> getClinics();
  Future<ClinicEntity> getClinicById(String id);
  Future<void> createClinic(ClinicEntity clinic);
  Future<void> updateClinic(ClinicEntity clinic);
  Future<void> suspendClinic(String id);
}
