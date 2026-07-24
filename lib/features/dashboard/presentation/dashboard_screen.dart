import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../clinics/presentation/clinics_provider.dart';
import '../../patients/presentation/patients_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ── Single Source of Truth ──────────────────────────────────────────────
    final clinics = ref.watch(clinicsProvider);
    final patients = ref.watch(patientsProvider);

    final totalClinics = clinics.length;
    final activeClinics = clinics.where((c) => c.isActive).length;
    final totalDoctors = clinics.length; // 1 doctor per clinic in this model
    final totalPatients = patients.length;
    final activePatients = patients.where((p) => p.isActive).length;
    final blockedCount =
        (clinics.where((c) => !c.isActive).length) +
        (patients.where((p) => !p.isActive).length);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ───────────────────────────────────────────────────────
            Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text(
                  'Overview Dashboard',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.green[300]!),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'Live',
                        style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w600,
                            fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Metrics update in real-time as you add, edit, or block records.',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
  
            // ── Stat Cards ───────────────────────────────────────────────────
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                int crossAxisCount = 3;
                if (width < 600) {
                  crossAxisCount = 1;
                } else if (width < 900) {
                  crossAxisCount = 2;
                }
                final double cardWidth = (width - (crossAxisCount - 1) * 16) / crossAxisCount;
                final double aspect = cardWidth / 140.0;
                
                return GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: aspect,
                  children: [
                    _buildStatCard(
                      title: 'Total Clinics',
                      value: '$totalClinics',
                      subLabel: '$activeClinics active',
                      icon: Icons.local_hospital,
                      color: Colors.blue,
                    ),
                    _buildStatCard(
                      title: 'Registered Doctors',
                      value: '$totalDoctors',
                      subLabel: '${totalClinics - activeClinics} suspended',
                      icon: Icons.person,
                      color: Colors.teal,
                    ),
                    _buildStatCard(
                      title: 'Global Patients',
                      value: '$totalPatients',
                      subLabel: '$activePatients active',
                      icon: Icons.people,
                      color: Colors.orange,
                    ),
                    _buildStatCard(
                      title: 'Active Clinics',
                      value: '$activeClinics',
                      subLabel: 'of $totalClinics total',
                      icon: Icons.verified,
                      color: Colors.green,
                    ),
                    _buildStatCard(
                      title: 'Active Patients',
                      value: '$activePatients',
                      subLabel: 'of $totalPatients total',
                      icon: Icons.how_to_reg,
                      color: Colors.indigo,
                    ),
                    _buildStatCard(
                      title: 'Blocked / Suspended',
                      value: '$blockedCount',
                      subLabel: 'across all entities',
                      icon: Icons.block,
                      color: Colors.red,
                    ),
                    _buildStatCard(
                      title: 'Partner Laboratories',
                      value: 'قريبًا',
                      subLabel: 'Coming soon',
                      icon: Icons.science,
                      color: Colors.grey,
                      isComingSoon: true,
                    ),
                    _buildStatCard(
                      title: 'Partner Pharmacies',
                      value: 'قريبًا',
                      subLabel: 'Coming soon',
                      icon: Icons.local_pharmacy,
                      color: Colors.grey,
                      isComingSoon: true,
                    ),
                    _buildStatCard(
                      title: 'Platform Revenue',
                      value: 'قريبًا',
                      subLabel: 'Analytics coming soon',
                      icon: Icons.monetization_on,
                      color: Colors.grey,
                      isComingSoon: true,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subLabel,
    required IconData icon,
    required Color color,
    bool isComingSoon = false,
  }) {
    return Card(
      elevation: isComingSoon ? 0 : 2,
      color: isComingSoon ? Colors.grey[100] : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isComingSoon
            ? BorderSide(color: Colors.grey[300]!)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isComingSoon
                        ? Colors.grey[200]
                        : color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon,
                      color: isComingSoon ? Colors.grey[400] : color, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      color: isComingSoon ? Colors.grey[400] : Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: isComingSoon ? Colors.grey[400] : Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subLabel,
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}
