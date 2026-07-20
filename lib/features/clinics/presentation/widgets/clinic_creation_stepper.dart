import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../clinics_provider.dart';
import '../../domain/entities/clinic_entity.dart';
import 'package:uuid/uuid.dart';

class ClinicCreationStepper extends ConsumerStatefulWidget {
  const ClinicCreationStepper({super.key});

  @override
  ConsumerState<ClinicCreationStepper> createState() => _ClinicCreationStepperState();
}

class _ClinicCreationStepperState extends ConsumerState<ClinicCreationStepper> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 600,
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Create New Clinic', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Flexible(
            child: Stepper(
              type: StepperType.horizontal,
              currentStep: _currentStep,
              onStepContinue: () {
                if (_currentStep < 2) {
                  setState(() => _currentStep++);
                } else {
                  // Generate Mock Clinic and save to Provider
                  final newClinic = ClinicEntity(
                    id: const Uuid().v4(),
                    doctorName: 'Dr. Newly Added',
                    email: 'new@clinic.com',
                    phone: '+111222333',
                    speciality: 'Neurology',
                    bio: 'Generated mock clinic',
                    clinicName: 'New Clinic Center',
                    address: '456 Mock Ave',
                    latitude: 0,
                    longitude: 0,
                    operatingHours: '10:00 - 18:00',
                    averageExamTimeMinutes: 20,
                    paymentConfig: PaymentConfig(examinationFee: 100, followUpFee: 50),
                    isActive: true,
                  );
                  ref.read(clinicsProvider.notifier).addClinic(newClinic);
                  Navigator.of(context).pop(); // Save & Close
                }
              },
              onStepCancel: () {
                if (_currentStep > 0) {
                  setState(() => _currentStep--);
                } else {
                  Navigator.of(context).pop();
                }
              },
              steps: [
                Step(
                  title: const Text('Doctor Info'),
                  content: Column(
                    children: [
                      TextFormField(decoration: const InputDecoration(labelText: 'Full Name')),
                      TextFormField(decoration: const InputDecoration(labelText: 'Email')),
                      TextFormField(decoration: const InputDecoration(labelText: 'Phone')),
                      TextFormField(decoration: const InputDecoration(labelText: 'Speciality')),
                    ],
                  ),
                  isActive: _currentStep >= 0,
                ),
                Step(
                  title: const Text('Clinic Config'),
                  content: Column(
                    children: [
                      TextFormField(decoration: const InputDecoration(labelText: 'Clinic Name')),
                      TextFormField(decoration: const InputDecoration(labelText: 'Address')),
                      TextFormField(decoration: const InputDecoration(labelText: 'Operating Hours')),
                      TextFormField(decoration: const InputDecoration(labelText: 'Avg Exam Time (mins)')),
                    ],
                  ),
                  isActive: _currentStep >= 1,
                ),
                Step(
                  title: const Text('Payment Configuration'),
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('New Examination (كشف جديد)', style: TextStyle(fontWeight: FontWeight.bold)),
                      TextFormField(decoration: const InputDecoration(labelText: 'Examination Fee')),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: () {}, // Upload QR
                        icon: const Icon(Icons.qr_code),
                        label: const Text('Upload Vodafone Cash QR'),
                      ),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 16),
                      const Text('Follow-up (إعادة)', style: TextStyle(fontWeight: FontWeight.bold)),
                      TextFormField(decoration: const InputDecoration(labelText: 'Follow-up Fee')),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: () {}, // Upload QR
                        icon: const Icon(Icons.qr_code),
                        label: const Text('Upload Vodafone Cash QR'),
                      ),
                    ],
                  ),
                  isActive: _currentStep >= 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
