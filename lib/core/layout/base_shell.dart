import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dynamic_sidebar.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/clinics/presentation/clinics_screen.dart';
import '../../features/clinics/presentation/doctor_portal_stub.dart';
import '../../features/patients/presentation/patients_screen.dart';
import '../../features/patients/presentation/patient_portal_stub.dart';
import '../providers/impersonation_provider.dart';

class BaseShell extends ConsumerWidget {
  const BaseShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = ref.watch(currentRouteProvider);
    final impersonation = ref.watch(impersonationProvider);

    // ── Impersonation takes over the entire shell ──────────────────────────
    if (impersonation.type == ImpersonationType.doctor) {
      // Push the doctor portal on the next frame to avoid build-phase navigation
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const DoctorPortalStub()),
        );
      });
    } else if (impersonation.type == ImpersonationType.patient) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const PatientPortalStub()),
        );
      });
    }

    // ── Normal Admin Shell ─────────────────────────────────────────────────
    Widget content;
    switch (currentRoute) {
      case '/overview':
        content = const DashboardScreen();
        break;
      case '/clinics':
        content = const ClinicsScreen();
        break;
      case '/patients':
        content = const PatientsScreen();
        break;
      default:
        content = Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.construction, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 16),
              const Text(
                'Coming Soon',
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
            ],
          ),
        );
    }

    return Scaffold(
      body: Row(
        children: [
          const DynamicSidebar(),
          Expanded(
            child: Column(
              children: [
                _buildGlobalHeader(context, ref, impersonation),
                Expanded(
                  child: Container(
                    color: Colors.grey[100],
                    child: content,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlobalHeader(
      BuildContext context, WidgetRef ref, ImpersonationState impersonation) {
    return Container(
      height: 60,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Search Bar
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Global Search...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                fillColor: Colors.grey[200],
                filled: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          const SizedBox(width: 20),
          // Right-side actions
          Row(
            children: [
              IconButton(
                  icon: const Icon(Icons.notifications_none),
                  onPressed: () {}),
              const SizedBox(width: 16),
              const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Text('A'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
