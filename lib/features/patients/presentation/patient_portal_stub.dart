import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/impersonation_provider.dart';
import 'patients_provider.dart';

/// Minimal Patient Portal shown when the Admin uses "Test Flow".
/// Replace with real PatientPortalMain when available.
class PatientPortalStub extends ConsumerWidget {
  const PatientPortalStub({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final impersonation = ref.watch(impersonationProvider);
    final patients = ref.watch(patientsProvider);
    final patientId = impersonation.patient?.id;
    final patient = patientId != null
        ? patients.firstWhere((p) => p.id == patientId, orElse: () => impersonation.patient!)
        : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo[700],
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.amber),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Test Mode — Patient Portal Preview',
                style: TextStyle(color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              ref.read(impersonationProvider.notifier).exitImpersonation();
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.exit_to_app, color: Colors.white),
            label: const Text(
              'Back to Admin',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: patient == null
          ? const Center(child: Text('No patient data found.'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Warning Banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.indigo[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.indigo[200]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.indigo[500]),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'You are previewing the Patient Portal as '
                            '"${patient.fullName}". '
                            'This is a test session. Press "Back to Admin" to exit.',
                            style: TextStyle(color: Colors.indigo[900]),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Patient Profile Card
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundColor: Colors.indigo[100],
                                child: Text(
                                  patient.fullName.isNotEmpty
                                      ? patient.fullName[0]
                                      : 'P',
                                  style: TextStyle(
                                    fontSize: 32,
                                    color: Colors.indigo[700],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    patient.fullName,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: patient.isActive
                                          ? Colors.green[50]
                                          : Colors.red[50],
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: patient.isActive
                                            ? Colors.green[300]!
                                            : Colors.red[300]!,
                                      ),
                                    ),
                                    child: Text(
                                      patient.isActive ? 'Active' : 'Blocked',
                                      style: TextStyle(
                                        color: patient.isActive
                                            ? Colors.green[700]
                                            : Colors.red[700],
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Divider(height: 32),
                          _infoRow(Icons.email, 'Email', patient.email),
                          _infoRow(Icons.phone, 'Phone', patient.phone),
                          _infoRow(Icons.wc, 'Gender', patient.gender),
                          _infoRow(
                            Icons.cake,
                            'Date of Birth',
                            patient.dob.toLocal().toString().split(' ')[0],
                          ),
                          _infoRow(
                            Icons.calendar_today,
                            'Joined',
                            patient.joinedDate
                                .toLocal()
                                .toString()
                                .split(' ')[0],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  static Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[600]),
          const SizedBox(width: 10),
          Text('$label: ',
              style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
