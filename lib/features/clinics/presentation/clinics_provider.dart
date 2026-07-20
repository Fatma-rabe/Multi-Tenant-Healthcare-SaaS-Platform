import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/entities/clinic_entity.dart';
import '../data/repositories/mock_clinic_repository.dart';

final clinicRepositoryProvider = Provider((ref) => MockClinicRepository());

class ClinicsNotifier extends AsyncNotifier<List<ClinicEntity>> {
  @override
  Future<List<ClinicEntity>> build() async {
    return ref.read(clinicRepositoryProvider).getClinics();
  }

  Future<void> addClinic(ClinicEntity clinic) async {
    state = const AsyncLoading();
    await ref.read(clinicRepositoryProvider).createClinic(clinic);
    state = await AsyncValue.guard(() => ref.read(clinicRepositoryProvider).getClinics());
  }

  Future<void> suspendClinic(String id) async {
    state = const AsyncLoading();
    await ref.read(clinicRepositoryProvider).suspendClinic(id);
    state = await AsyncValue.guard(() => ref.read(clinicRepositoryProvider).getClinics());
  }
}

final clinicsProvider = AsyncNotifierProvider<ClinicsNotifier, List<ClinicEntity>>(ClinicsNotifier.new);
