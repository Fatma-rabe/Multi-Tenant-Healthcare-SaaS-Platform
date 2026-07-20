import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/clinic_creation_stepper.dart';
import 'clinics_provider.dart';

class ClinicsScreen extends ConsumerWidget {
  const ClinicsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clinicsState = ref.watch(clinicsProvider);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Clinics Management', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => const Dialog(
                      child: ClinicCreationStepper(),
                    ),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Clinic'),
              )
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Card(
              child: clinicsState.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(child: Text('Error: $error')),
                data: (clinics) => SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('Clinic ID')),
                        DataColumn(label: Text('Doctor Name')),
                        DataColumn(label: Text('Speciality')),
                        DataColumn(label: Text('Status')),
                        DataColumn(label: Text('Actions')),
                      ],
                      rows: clinics.map((clinic) => DataRow(cells: [
                        DataCell(Text(clinic.id.length > 8 ? clinic.id.substring(0, 8) : clinic.id)), // Short ID
                        DataCell(Text(clinic.doctorName)),
                        DataCell(Text(clinic.speciality)),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: clinic.isActive ? Colors.green[100] : Colors.red[100], 
                              borderRadius: BorderRadius.circular(12)
                            ),
                            child: Text(clinic.isActive ? 'Active' : 'Suspended', style: TextStyle(color: clinic.isActive ? Colors.green : Colors.red)),
                          ),
                        ),
                        DataCell(
                          Row(
                            children: [
                              IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () {}),
                              IconButton(
                                icon: Icon(clinic.isActive ? Icons.block : Icons.restore, color: clinic.isActive ? Colors.red : Colors.green),
                                onPressed: () {
                                  if (clinic.isActive) {
                                    ref.read(clinicsProvider.notifier).suspendClinic(clinic.id);
                                  }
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
}
