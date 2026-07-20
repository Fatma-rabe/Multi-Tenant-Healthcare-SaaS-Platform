abstract class MedicalEvent {
  final String id;
  final DateTime date;
  final String providerId; // Clinic, Lab, or Pharmacy ID

  MedicalEvent({
    required this.id,
    required this.date,
    required this.providerId,
  });
}

class Prescription extends MedicalEvent {
  final List<String> medications;
  final String notes;

  Prescription({
    required super.id,
    required super.date,
    required super.providerId,
    required this.medications,
    this.notes = '',
  });
}

class LabRequest extends MedicalEvent {
  final List<String> tests;
  final String priority;

  LabRequest({
    required super.id,
    required super.date,
    required super.providerId,
    required this.tests,
    this.priority = 'normal',
  });
}

class Diagnosis extends MedicalEvent {
  final String description;
  
  Diagnosis({
    required super.id,
    required super.date,
    required super.providerId,
    required this.description,
  });
}

class MedicalRecordEntity {
  final String recordId;
  final String patientId;
  final List<MedicalEvent> events;

  MedicalRecordEntity({
    required this.recordId,
    required this.patientId,
    this.events = const [],
  });

  // Extensible helper methods
  List<T> getEventsOfType<T extends MedicalEvent>() {
    return events.whereType<T>().toList();
  }
}
