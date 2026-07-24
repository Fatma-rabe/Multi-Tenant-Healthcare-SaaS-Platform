import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/clinics/data/models/clinic_model.dart';
import '../../features/patients/data/models/patient_model.dart';

// ---------------------------------------------------------------------------
// Impersonation State
// ---------------------------------------------------------------------------

/// Represents who the admin is currently impersonating.
enum ImpersonationType { none, doctor, patient }

class ImpersonationState {
  final ImpersonationType type;
  final ClinicModel? clinic; // set when type == doctor
  final PatientModel? patient; // set when type == patient

  const ImpersonationState.none()
      : type = ImpersonationType.none,
        clinic = null,
        patient = null;

  const ImpersonationState.asDoctor(ClinicModel c)
      : type = ImpersonationType.doctor,
        clinic = c,
        patient = null;

  const ImpersonationState.asPatient(PatientModel p)
      : type = ImpersonationType.patient,
        clinic = null,
        patient = p;
}

class ImpersonationNotifier extends Notifier<ImpersonationState> {
  @override
  ImpersonationState build() => const ImpersonationState.none();

  void impersonateDoctor(ClinicModel clinic) =>
      state = ImpersonationState.asDoctor(clinic);

  void impersonatePatient(PatientModel patient) =>
      state = ImpersonationState.asPatient(patient);

  void exitImpersonation() => state = const ImpersonationState.none();
}

final impersonationProvider =
    NotifierProvider<ImpersonationNotifier, ImpersonationState>(
        ImpersonationNotifier.new);
