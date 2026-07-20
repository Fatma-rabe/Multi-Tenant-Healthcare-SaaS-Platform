import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../emr/presentation/emr_viewer.dart';
import 'patients_provider.dart';
import '../domain/entities/patient_entity.dart';
import 'package:uuid/uuid.dart';

class PatientsScreen extends ConsumerWidget {
  const PatientsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final patientsState = ref.watch(patientsProvider);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Patients Directory', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                onPressed: () {
                  _showQuickAddModal(context, ref);
                },
                icon: const Icon(Icons.person_add),
                label: const Text('Quick Add Patient'),
              )
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Card(
              child: patientsState.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(child: Text('Error: $error')),
                data: (patients) => SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('Patient ID')),
                        DataColumn(label: Text('Full Name')),
                        DataColumn(label: Text('Phone')),
                        DataColumn(label: Text('Email')),
                        DataColumn(label: Text('Joined Date')),
                        DataColumn(label: Text('Actions')),
                      ],
                      rows: patients.map((patient) => DataRow(cells: [
                        DataCell(Text(patient.id.length > 8 ? patient.id.substring(0, 8) : patient.id)), // Short ID
                        DataCell(Text(patient.fullName)),
                        DataCell(Text(patient.phone)),
                        DataCell(Text(patient.email)),
                        DataCell(Text(patient.joinedDate.toLocal().toString().split(' ')[0])),
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.folder_shared, color: Colors.blue),
                                tooltip: 'View EMR',
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(builder: (_) => EMRViewer(patientId: patient.id)),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ])).toList(),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  void _showQuickAddModal(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Quick Add Patient'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(decoration: const InputDecoration(labelText: 'Full Name')),
              const SizedBox(height: 8),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 8),
              TextFormField(decoration: const InputDecoration(labelText: 'Email')),
              const SizedBox(height: 8),
              TextFormField(decoration: const InputDecoration(labelText: 'Gender')),
              const SizedBox(height: 8),
              TextFormField(
                decoration: const InputDecoration(labelText: 'DOB (YYYY-MM-DD)'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final newPatient = PatientEntity(
                id: const Uuid().v4(),
                fullName: 'New Patient',
                phone: '+0000000',
                email: 'new@patient.com',
                gender: 'Male',
                dob: DateTime(2000, 1, 1),
                joinedDate: DateTime.now(),
              );
              ref.read(patientsProvider.notifier).addPatient(newPatient);
              Navigator.of(context).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
