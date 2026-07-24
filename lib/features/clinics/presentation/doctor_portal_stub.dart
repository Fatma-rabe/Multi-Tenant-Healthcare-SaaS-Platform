import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/impersonation_provider.dart';
import 'clinics_provider.dart';

/// Minimal Doctor Portal shown when the Admin uses "Test Flow".
/// Replace this with the real DoctorPortalMain widget when available.
class DoctorPortalStub extends ConsumerWidget {
  const DoctorPortalStub({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final impersonation = ref.watch(impersonationProvider);
    final clinics = ref.watch(clinicsProvider);
    final clinicId = impersonation.clinic?.id;
    final clinic = clinicId != null
        ? clinics.firstWhere((c) => c.id == clinicId, orElse: () => impersonation.clinic!)
        : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[700],
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.amber),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Test Mode — Doctor Portal Preview',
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
      body: clinic == null
          ? const Center(child: Text('No clinic data found.'))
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
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber[400]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.amber[700]),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'You are previewing the Doctor Portal as '
                            '"${clinic.doctorName}". '
                            'This is a test session. Press "Back to Admin" to exit.',
                            style: TextStyle(color: Colors.amber[900]),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Doctor Profile Card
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
                                backgroundColor: Colors.purple[100],
                                child: Text(
                                  clinic.doctorName.isNotEmpty
                                      ? clinic.doctorName[0]
                                      : 'D',
                                  style: TextStyle(
                                    fontSize: 32,
                                    color: Colors.purple[700],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    clinic.doctorName,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    clinic.speciality,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.purple[600],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Divider(height: 32),
                          _infoRow(Icons.local_hospital, 'Clinic', clinic.clinicName),
                          _infoRow(Icons.email, 'Email', clinic.email),
                          _infoRow(Icons.phone, 'Phone', clinic.phone),
                          _infoRow(Icons.location_on, 'Address', clinic.address),
                          _infoRow(
                              Icons.access_time, 'Hours', clinic.operatingHours),
                          _infoRow(Icons.timer, 'Avg Exam Time',
                              '${clinic.averageExamTimeMinutes} minutes'),
                          _infoRow(Icons.payment, 'Examination Fee',
                              '${clinic.paymentConfig.examinationFee}'),
                          _infoRow(Icons.refresh, 'Follow-up Fee',
                              '${clinic.paymentConfig.followUpFee}'),
                          if (clinic.bio.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            const Text('Bio',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(clinic.bio),
                          ],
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
