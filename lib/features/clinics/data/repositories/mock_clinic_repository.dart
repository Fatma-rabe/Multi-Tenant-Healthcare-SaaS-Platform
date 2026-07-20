import '../../domain/entities/clinic_entity.dart';
import '../../domain/repositories/clinic_repository_interface.dart';
import '../models/clinic_model.dart';
import 'package:uuid/uuid.dart';

class MockClinicRepository implements IClinicRepository {
  final List<ClinicModel> _mockClinics = [
    ClinicModel(
      id: '1',
      doctorName: 'Dr. John Doe',
      email: 'john.doe@clinic.com',
      phone: '+1234567890',
      speciality: 'Cardiology',
      bio: 'Expert in heart diseases.',
      clinicName: 'HeartCare Clinic',
      address: '123 Main St, NY',
      latitude: 40.7128,
      longitude: -74.0060,
      operatingHours: '09:00 - 17:00',
      averageExamTimeMinutes: 30,
      paymentConfig: PaymentConfigModel(
        examinationFee: 150.0,
        followUpFee: 50.0,
      ),
      isActive: true,
    ),
  ];

  @override
  Future<void> createClinic(ClinicEntity clinic) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final newClinic = ClinicModel(
      id: const Uuid().v4(),
      doctorName: clinic.doctorName,
      email: clinic.email,
      phone: clinic.phone,
      speciality: clinic.speciality,
      bio: clinic.bio,
      clinicName: clinic.clinicName,
      address: clinic.address,
      latitude: clinic.latitude,
      longitude: clinic.longitude,
      operatingHours: clinic.operatingHours,
      averageExamTimeMinutes: clinic.averageExamTimeMinutes,
      paymentConfig: PaymentConfigModel(
        examinationFee: clinic.paymentConfig.examinationFee,
        examinationQrCodePath: clinic.paymentConfig.examinationQrCodePath,
        followUpFee: clinic.paymentConfig.followUpFee,
        followUpQrCodePath: clinic.paymentConfig.followUpQrCodePath,
      ),
      isActive: clinic.isActive,
      profileImageUrl: clinic.profileImageUrl,
    );
    _mockClinics.add(newClinic);
  }

  @override
  Future<ClinicEntity> getClinicById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockClinics.firstWhere((c) => c.id == id);
  }

  @override
  Future<List<ClinicEntity>> getClinics() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    return List.from(_mockClinics);
  }

  @override
  Future<void> suspendClinic(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _mockClinics.indexWhere((c) => c.id == id);
    if (index != -1) {
      final clinic = _mockClinics[index];
      _mockClinics[index] = ClinicModel(
        id: clinic.id,
        doctorName: clinic.doctorName,
        email: clinic.email,
        phone: clinic.phone,
        speciality: clinic.speciality,
        bio: clinic.bio,
        clinicName: clinic.clinicName,
        address: clinic.address,
        latitude: clinic.latitude,
        longitude: clinic.longitude,
        operatingHours: clinic.operatingHours,
        averageExamTimeMinutes: clinic.averageExamTimeMinutes,
        paymentConfig: clinic.paymentConfig as PaymentConfigModel,
        isActive: false,
        profileImageUrl: clinic.profileImageUrl,
      );
    }
  }

  @override
  Future<void> updateClinic(ClinicEntity clinic) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final index = _mockClinics.indexWhere((c) => c.id == clinic.id);
    if (index != -1) {
      _mockClinics[index] = clinic as ClinicModel;
    }
  }
}
