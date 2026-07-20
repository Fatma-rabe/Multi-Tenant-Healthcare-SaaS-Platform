import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dynamic_sidebar.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/clinics/presentation/clinics_screen.dart';
import '../../features/patients/presentation/patients_screen.dart';

class BaseShell extends ConsumerWidget {
  const BaseShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = ref.watch(currentRouteProvider);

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
        content = const Center(child: Text('Coming Soon or Not Implemented Yet'));
    }

    return Scaffold(
      body: Row(
        children: [
          const DynamicSidebar(),
          Expanded(
            child: Column(
              children: [
                _buildGlobalHeader(),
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

  Widget _buildGlobalHeader() {
    return Container(
      height: 60,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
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
          Row(
            children: [
              IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
              const SizedBox(width: 16),
              const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Text('A'), // Admin Profile
              ),
            ],
          )
        ],
      ),
    );
  }
}
