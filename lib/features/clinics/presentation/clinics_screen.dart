import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/clinic_creation_stepper.dart';
import 'clinics_provider.dart';
import '../data/models/clinic_model.dart';
import '../../../core/providers/impersonation_provider.dart';

class ClinicsScreen extends ConsumerWidget {
  const ClinicsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Synchronous watch — no .when() needed
    final clinics = ref.watch(clinicsProvider);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ─────────────────────────────────────────────────────
          Wrap(
            spacing: 16,
            runSpacing: 12,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'Clinics Management',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => const Dialog(
                    child: ClinicCreationStepper(),
                  ),
                ),
                icon: const Icon(Icons.add),
                label: const Text('Add Clinic'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // ── Data Table ──────────────────────────────────────────────────
          Expanded(
            child: Card(
              child: clinics.isEmpty
                  ? const Center(child: Text('No clinics found.'))
                  : SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columnSpacing: 20,
                          columns: const [
                            DataColumn(label: Text('ID')),
                            DataColumn(label: Text('Doctor Name')),
                            DataColumn(label: Text('Clinic')),
                            DataColumn(label: Text('Speciality')),
                            DataColumn(label: Text('Status')),
                            DataColumn(label: Text('Actions')),
                          ],
                          rows: clinics
                              .map((clinic) => _buildRow(context, ref, clinic))
                              .toList(),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  DataRow _buildRow(
      BuildContext context, WidgetRef ref, ClinicModel clinic) {
    final isActive = clinic.isActive;

    return DataRow(cells: [
      // ID
      DataCell(Text(
        clinic.id.length > 10 ? clinic.id.substring(0, 10) : clinic.id,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      )),

      // Doctor Name
      DataCell(Text(clinic.doctorName)),

      // Clinic Name
      DataCell(Text(clinic.clinicName)),

      // Speciality
      DataCell(Text(clinic.speciality)),

      // Status badge
      DataCell(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: isActive ? Colors.green[50] : Colors.red[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive ? Colors.green[300]! : Colors.red[300]!,
            ),
          ),
          child: Text(
            isActive ? 'Active' : 'Suspended',
            style: TextStyle(
              color: isActive ? Colors.green[700] : Colors.red[700],
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
      ),

      // Actions
      DataCell(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Edit ───────────────────────────────────────────────────────
            Tooltip(
              message: 'Edit Clinic',
              child: IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () =>
                    _showEditModal(context, ref, clinic),
              ),
            ),

            // ── Block / Unblock (TRUE TOGGLE) ───────────────────────────
            Tooltip(
              message: isActive ? 'Suspend Clinic' : 'Restore Clinic',
              child: IconButton(
                icon: Icon(
                  isActive ? Icons.block : Icons.restore,
                  color: isActive ? Colors.red[400] : Colors.green[600],
                ),
                onPressed: () =>
                    ref.read(clinicsProvider.notifier).toggleStatus(clinic.id),
              ),
            ),

            // ── Test Flow (Impersonate Doctor) ─────────────────────────
            Tooltip(
              message: 'دخول بالحساب — Test Doctor Flow',
              child: IconButton(
                icon: const Icon(Icons.login, color: Colors.purple),
                onPressed: () {
                  ref
                      .read(impersonationProvider.notifier)
                      .impersonateDoctor(clinic);
                },
              ),
            ),
          ],
        ),
      ),
    ]);
  }

  // ── Edit Modal — pre-populated with existing entity data ────────────────
  void _showEditModal(
      BuildContext context, WidgetRef ref, ClinicModel clinic) {
    final doctorNameCtrl =
        TextEditingController(text: clinic.doctorName);
    final emailCtrl = TextEditingController(text: clinic.email);
    final phoneCtrl = TextEditingController(text: clinic.phone);
    final specialityCtrl = TextEditingController(text: clinic.speciality);
    final bioCtrl = TextEditingController(text: clinic.bio);
    final clinicNameCtrl = TextEditingController(text: clinic.clinicName);
    final addressCtrl = TextEditingController(text: clinic.address);
    final operatingHoursCtrl =
        TextEditingController(text: clinic.operatingHours);
    final examTimeCtrl =
        TextEditingController(text: clinic.averageExamTimeMinutes.toString());
    final examFeeCtrl = TextEditingController(
        text: clinic.paymentConfig.examinationFee.toString());
    final followUpFeeCtrl = TextEditingController(
        text: clinic.paymentConfig.followUpFee.toString());

    void dispose() {
      doctorNameCtrl.dispose();
      emailCtrl.dispose();
      phoneCtrl.dispose();
      specialityCtrl.dispose();
      bioCtrl.dispose();
      clinicNameCtrl.dispose();
      addressCtrl.dispose();
      operatingHoursCtrl.dispose();
      examTimeCtrl.dispose();
      examFeeCtrl.dispose();
      followUpFeeCtrl.dispose();
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit — ${clinic.clinicName}'),
        content: SizedBox(
          width: 520,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SectionHeader('Doctor Info'),
                _field(doctorNameCtrl, 'Doctor Name'),
                _field(emailCtrl, 'Email', type: TextInputType.emailAddress),
                _field(phoneCtrl, 'Phone', type: TextInputType.phone),
                _field(specialityCtrl, 'Speciality'),
                _field(bioCtrl, 'Bio', maxLines: 2),
                const SizedBox(height: 16),
                const _SectionHeader('Clinic Config'),
                _field(clinicNameCtrl, 'Clinic Name'),
                _field(addressCtrl, 'Address'),
                _field(operatingHoursCtrl, 'Operating Hours'),
                _field(examTimeCtrl, 'Avg Exam Time (mins)',
                    type: TextInputType.number),
                const SizedBox(height: 16),
                const _SectionHeader('Payment'),
                _field(examFeeCtrl, 'Examination Fee',
                    type: TextInputType.number),
                _field(followUpFeeCtrl, 'Follow-up Fee',
                    type: TextInputType.number),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              dispose();
              Navigator.of(ctx).pop();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Build updated model from controller values
              final updated = clinic.copyWith(
                doctorName: doctorNameCtrl.text.trim(),
                email: emailCtrl.text.trim(),
                phone: phoneCtrl.text.trim(),
                speciality: specialityCtrl.text.trim(),
                bio: bioCtrl.text.trim(),
                clinicName: clinicNameCtrl.text.trim(),
                address: addressCtrl.text.trim(),
                operatingHours: operatingHoursCtrl.text.trim(),
                averageExamTimeMinutes:
                    int.tryParse(examTimeCtrl.text.trim()) ??
                        clinic.averageExamTimeMinutes,
                paymentConfig: PaymentConfigModel(
                  examinationFee: double.tryParse(examFeeCtrl.text.trim()) ??
                      clinic.paymentConfig.examinationFee,
                  followUpFee: double.tryParse(followUpFeeCtrl.text.trim()) ??
                      clinic.paymentConfig.followUpFee,
                  examinationQrCodePath:
                      clinic.paymentConfig.examinationQrCodePath,
                  followUpQrCodePath: clinic.paymentConfig.followUpQrCodePath,
                ),
              );
              ref.read(clinicsProvider.notifier).updateClinic(updated);
              dispose();
              Navigator.of(ctx).pop();
            },
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );
  }

  static Widget _field(
    TextEditingController ctrl,
    String label, {
    TextInputType type = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        keyboardType: type,
        maxLines: maxLines,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: Colors.blueGrey,
        ),
      ),
    );
  }
}
