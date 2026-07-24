import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../data/models/clinic_model.dart';

// ---------------------------------------------------------------------------
// Seed Data
// ---------------------------------------------------------------------------
final _seedClinics = <ClinicModel>[
  ClinicModel(
    id: 'clinic-001',
    doctorName: 'Dr. John Doe',
    email: 'john.doe@clinic.com',
    phone: '+1234567890',
    speciality: 'Cardiology',
    bio: 'Expert in heart diseases with 15+ years of experience.',
    clinicName: 'HeartCare Clinic',
    address: '123 Main St, New York, NY',
    latitude: 40.7128,
    longitude: -74.0060,
    operatingHours: '09:00 - 17:00',
    averageExamTimeMinutes: 30,
    paymentConfig: PaymentConfigModel(
      examinationFee: 150.0,
      followUpFee: 50.0,
    ),
    isActive: true,
  ),
  ClinicModel(
    id: 'clinic-002',
    doctorName: 'Dr. Sarah Al-Rashid',
    email: 'sarah.rashid@neuro.com',
    phone: '+9715551234',
    speciality: 'Neurology',
    bio: 'Specialist in neurological disorders.',
    clinicName: 'NeuroMind Center',
    address: '88 Sheikh Zayed Rd, Dubai',
    latitude: 25.2048,
    longitude: 55.2708,
    operatingHours: '10:00 - 18:00',
    averageExamTimeMinutes: 45,
    paymentConfig: PaymentConfigModel(
      examinationFee: 200.0,
      followUpFee: 80.0,
    ),
    isActive: true,
  ),
];

// ---------------------------------------------------------------------------
// Notifier — synchronous in-memory state (no loading shimmer on mutations)
// ---------------------------------------------------------------------------
class ClinicsNotifier extends Notifier<List<ClinicModel>> {
  @override
  List<ClinicModel> build() => List.from(_seedClinics);

  // ---- CREATE ----
  void addClinic(ClinicModel clinic) {
    final withId = clinic.copyWith(id: const Uuid().v4());
    state = [...state, withId];
  }

  // ---- UPDATE ----
  void updateClinic(ClinicModel updated) {
    state = [
      for (final c in state) c.id == updated.id ? updated : c,
    ];
  }

  // ---- TOGGLE ACTIVE (bidirectional) ----
  void toggleStatus(String id) {
    state = [
      for (final c in state)
        c.id == id ? c.copyWith(isActive: !c.isActive) : c,
    ];
  }
}

final clinicsProvider =
    NotifierProvider<ClinicsNotifier, List<ClinicModel>>(ClinicsNotifier.new);
