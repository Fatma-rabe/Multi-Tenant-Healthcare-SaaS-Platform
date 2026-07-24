import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../emr/presentation/emr_viewer.dart';
import 'patients_provider.dart';
import '../data/models/patient_model.dart';
import '../../../core/providers/impersonation_provider.dart';

class PatientsScreen extends ConsumerWidget {
  const PatientsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Synchronous watch — no .when() needed
    final patients = ref.watch(patientsProvider);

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
                'Patients Directory',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddModal(context, ref),
                icon: const Icon(Icons.person_add),
                label: const Text('Quick Add Patient'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // ── Data Table ──────────────────────────────────────────────────
          Expanded(
            child: Card(
              child: patients.isEmpty
                  ? const Center(child: Text('No patients found.'))
                  : SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columnSpacing: 18,
                          columns: const [
                            DataColumn(label: Text('ID')),
                            DataColumn(label: Text('Full Name')),
                            DataColumn(label: Text('Phone')),
                            DataColumn(label: Text('Email')),
                            DataColumn(label: Text('Gender')),
                            DataColumn(label: Text('Joined')),
                            DataColumn(label: Text('Status')),
                            DataColumn(label: Text('Actions')),
                          ],
                          rows: patients
                              .map((p) => _buildRow(context, ref, p))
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
      BuildContext context, WidgetRef ref, PatientModel patient) {
    final isActive = patient.isActive;

    return DataRow(cells: [
      // ID
      DataCell(Text(
        patient.id.length > 10 ? patient.id.substring(0, 10) : patient.id,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      )),

      // Full Name
      DataCell(Text(patient.fullName)),

      // Phone
      DataCell(Text(patient.phone)),

      // Email
      DataCell(Text(patient.email)),

      // Gender
      DataCell(Text(patient.gender)),

      // Joined Date
      DataCell(Text(
        patient.joinedDate.toLocal().toString().split(' ')[0],
      )),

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
            isActive ? 'Active' : 'Blocked',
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
            // ── View EMR ─────────────────────────────────────────────────
            Tooltip(
              message: 'View EMR',
              child: IconButton(
                icon: const Icon(Icons.folder_shared, color: Colors.blue),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => EMRViewer(patientId: patient.id)),
                ),
              ),
            ),

            // ── Edit ─────────────────────────────────────────────────────
            Tooltip(
              message: 'Edit Patient',
              child: IconButton(
                icon: const Icon(Icons.edit, color: Colors.orange),
                onPressed: () => _showEditModal(context, ref, patient),
              ),
            ),

            // ── Block / Unblock (TRUE TOGGLE) ────────────────────────────
            Tooltip(
              message: isActive ? 'Block Patient' : 'Unblock Patient',
              child: IconButton(
                icon: Icon(
                  isActive ? Icons.block : Icons.restore,
                  color: isActive ? Colors.red[400] : Colors.green[600],
                ),
                onPressed: () =>
                    ref.read(patientsProvider.notifier).toggleStatus(patient.id),
              ),
            ),

            // ── Test Flow (Impersonate Patient) ───────────────────────────
            Tooltip(
              message: 'دخول بالحساب — Test Patient Flow',
              child: IconButton(
                icon: const Icon(Icons.login, color: Colors.purple),
                onPressed: () {
                  ref
                      .read(impersonationProvider.notifier)
                      .impersonatePatient(patient);
                },
              ),
            ),
          ],
        ),
      ),
    ]);
  }

  // ── Add Patient Modal — fully bound controllers ─────────────────────────
  void _showAddModal(BuildContext context, WidgetRef ref) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final genderCtrl = TextEditingController();
    final dobCtrl = TextEditingController();

    void disposeAll() {
      nameCtrl.dispose();
      phoneCtrl.dispose();
      emailCtrl.dispose();
      genderCtrl.dispose();
      dobCtrl.dispose();
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Quick Add Patient'),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field(nameCtrl, 'Full Name *'),
              const SizedBox(height: 8),
              _field(phoneCtrl, 'Phone', type: TextInputType.phone),
              const SizedBox(height: 8),
              _field(emailCtrl, 'Email', type: TextInputType.emailAddress),
              const SizedBox(height: 8),
              _field(genderCtrl, 'Gender (Male / Female)'),
              const SizedBox(height: 8),
              _field(dobCtrl, 'Date of Birth (YYYY-MM-DD)'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              disposeAll();
              Navigator.of(ctx).pop();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              DateTime parsedDob;
              try {
                parsedDob = DateTime.parse(dobCtrl.text.trim());
              } catch (_) {
                parsedDob = DateTime(2000, 1, 1);
              }

              // Build from actual typed values — zero hardcoded strings
              final newPatient = PatientModel(
                id: '', // replaced with UUID in addPatient()
                fullName: nameCtrl.text.trim(),
                phone: phoneCtrl.text.trim(),
                email: emailCtrl.text.trim(),
                gender: genderCtrl.text.trim(),
                dob: parsedDob,
                joinedDate: DateTime.now(),
                isActive: true,
              );

              ref.read(patientsProvider.notifier).addPatient(newPatient);
              disposeAll();
              Navigator.of(ctx).pop();
            },
            child: const Text('Save Patient'),
          ),
        ],
      ),
    );
  }

  // ── Edit Patient Modal — pre-populated ──────────────────────────────────
  void _showEditModal(
      BuildContext context, WidgetRef ref, PatientModel patient) {
    final nameCtrl = TextEditingController(text: patient.fullName);
    final phoneCtrl = TextEditingController(text: patient.phone);
    final emailCtrl = TextEditingController(text: patient.email);
    final genderCtrl = TextEditingController(text: patient.gender);
    final dobCtrl = TextEditingController(
        text: patient.dob.toIso8601String().split('T')[0]);

    void disposeAll() {
      nameCtrl.dispose();
      phoneCtrl.dispose();
      emailCtrl.dispose();
      genderCtrl.dispose();
      dobCtrl.dispose();
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit — ${patient.fullName}'),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field(nameCtrl, 'Full Name'),
              const SizedBox(height: 8),
              _field(phoneCtrl, 'Phone', type: TextInputType.phone),
              const SizedBox(height: 8),
              _field(emailCtrl, 'Email', type: TextInputType.emailAddress),
              const SizedBox(height: 8),
              _field(genderCtrl, 'Gender'),
              const SizedBox(height: 8),
              _field(dobCtrl, 'Date of Birth (YYYY-MM-DD)'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              disposeAll();
              Navigator.of(ctx).pop();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              DateTime parsedDob;
              try {
                parsedDob = DateTime.parse(dobCtrl.text.trim());
              } catch (_) {
                parsedDob = patient.dob;
              }

              final updated = patient.copyWith(
                fullName: nameCtrl.text.trim(),
                phone: phoneCtrl.text.trim(),
                email: emailCtrl.text.trim(),
                gender: genderCtrl.text.trim(),
                dob: parsedDob,
              );

              ref.read(patientsProvider.notifier).updatePatient(updated);
              disposeAll();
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
  }) {
    return TextField(
      controller: ctrl,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
      keyboardType: type,
    );
  }
}
