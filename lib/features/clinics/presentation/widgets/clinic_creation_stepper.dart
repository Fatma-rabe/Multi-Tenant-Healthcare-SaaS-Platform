import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../clinics_provider.dart';
import '../../data/models/clinic_model.dart';

class ClinicCreationStepper extends ConsumerStatefulWidget {
  const ClinicCreationStepper({super.key});

  @override
  ConsumerState<ClinicCreationStepper> createState() =>
      _ClinicCreationStepperState();
}

class _ClinicCreationStepperState
    extends ConsumerState<ClinicCreationStepper> {
  int _currentStep = 0;

  // ── Step 1: Doctor Info ──────────────────────────────────────────────────
  final _doctorNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _specialityCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();

  // ── Step 2: Clinic Config ─────────────────────────────────────────────────
  final _clinicNameCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _latCtrl = TextEditingController();
  final _lngCtrl = TextEditingController();
  final _operatingHoursCtrl = TextEditingController();
  final _examTimeCtrl = TextEditingController();

  // ── Step 3: Payment ──────────────────────────────────────────────────────
  final _examFeeCtrl = TextEditingController();
  final _followUpFeeCtrl = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _doctorNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _specialityCtrl.dispose();
    _bioCtrl.dispose();
    _clinicNameCtrl.dispose();
    _addressCtrl.dispose();
    _latCtrl.dispose();
    _lngCtrl.dispose();
    _operatingHoursCtrl.dispose();
    _examTimeCtrl.dispose();
    _examFeeCtrl.dispose();
    _followUpFeeCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    // Build ClinicModel from actual controller text — zero hardcoded strings
    final newClinic = ClinicModel(
      id: '', // will be replaced with UUID in addClinic()
      doctorName: _doctorNameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      speciality: _specialityCtrl.text.trim(),
      bio: _bioCtrl.text.trim(),
      clinicName: _clinicNameCtrl.text.trim(),
      address: _addressCtrl.text.trim(),
      latitude: double.tryParse(_latCtrl.text.trim()) ?? 0.0,
      longitude: double.tryParse(_lngCtrl.text.trim()) ?? 0.0,
      operatingHours: _operatingHoursCtrl.text.trim(),
      averageExamTimeMinutes: int.tryParse(_examTimeCtrl.text.trim()) ?? 30,
      paymentConfig: PaymentConfigModel(
        examinationFee: double.tryParse(_examFeeCtrl.text.trim()) ?? 0.0,
        followUpFee: double.tryParse(_followUpFeeCtrl.text.trim()) ?? 0.0,
      ),
      isActive: true,
    );

    ref.read(clinicsProvider.notifier).addClinic(newClinic);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 620,
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Create New Clinic',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Flexible(
              child: Stepper(
                type: StepperType.horizontal,
                currentStep: _currentStep,
                onStepContinue: () {
                  if (_currentStep < 2) {
                    setState(() => _currentStep++);
                  } else {
                    _submit();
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
                  // ── Step 1: Doctor Info ─────────────────────────────────
                  Step(
                    title: const Text('Doctor Info'),
                    content: Column(
                      children: [
                        TextFormField(
                          controller: _doctorNameCtrl,
                          decoration:
                              const InputDecoration(labelText: 'Full Name *'),
                          validator: (v) =>
                              v == null || v.trim().isEmpty ? 'Required' : null,
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _emailCtrl,
                          decoration:
                              const InputDecoration(labelText: 'Email *'),
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _phoneCtrl,
                          decoration:
                              const InputDecoration(labelText: 'Phone *'),
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _specialityCtrl,
                          decoration:
                              const InputDecoration(labelText: 'Speciality *'),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _bioCtrl,
                          decoration:
                              const InputDecoration(labelText: 'Bio / About'),
                          maxLines: 2,
                        ),
                      ],
                    ),
                    isActive: _currentStep >= 0,
                  ),

                  // ── Step 2: Clinic Config ───────────────────────────────
                  Step(
                    title: const Text('Clinic Config'),
                    content: Column(
                      children: [
                        TextFormField(
                          controller: _clinicNameCtrl,
                          decoration:
                              const InputDecoration(labelText: 'Clinic Name *'),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _addressCtrl,
                          decoration:
                              const InputDecoration(labelText: 'Address *'),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _latCtrl,
                                decoration: const InputDecoration(
                                    labelText: 'Latitude'),
                                keyboardType: TextInputType.number,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                controller: _lngCtrl,
                                decoration: const InputDecoration(
                                    labelText: 'Longitude'),
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _operatingHoursCtrl,
                          decoration: const InputDecoration(
                              labelText: 'Operating Hours (e.g. 09:00 - 17:00)'),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _examTimeCtrl,
                          decoration: const InputDecoration(
                              labelText: 'Avg Exam Time (mins)'),
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                    isActive: _currentStep >= 1,
                  ),

                  // ── Step 3: Payment ─────────────────────────────────────
                  Step(
                    title: const Text('Payment'),
                    content: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'New Examination (كشف جديد)',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _examFeeCtrl,
                          decoration: const InputDecoration(
                              labelText: 'Examination Fee (EGP/USD)'),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: () {}, // QR upload — future implementation
                          icon: const Icon(Icons.qr_code),
                          label: const Text('Upload Vodafone Cash QR'),
                        ),
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 8),
                        const Text(
                          'Follow-up (إعادة)',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _followUpFeeCtrl,
                          decoration: const InputDecoration(
                              labelText: 'Follow-up Fee (EGP/USD)'),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: () {}, // QR upload — future implementation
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
      ),
    );
  }
}
