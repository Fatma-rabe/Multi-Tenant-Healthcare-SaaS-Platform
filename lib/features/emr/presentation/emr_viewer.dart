import 'package:flutter/material.dart';

class EMRViewer extends StatelessWidget {
  final String patientId;

  const EMRViewer({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('EMR Viewer - Patient $patientId'),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Patient History Timeline',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildTimelineItem(
                    date: '2023-10-12',
                    provider: 'HeartCare Clinic (CL-001)',
                    title: 'Diagnosis: Hypertension',
                    description: 'Prescribed Lisinopril 10mg daily.',
                    icon: Icons.monitor_heart,
                    color: Colors.redAccent,
                  ),
                  _buildTimelineItem(
                    date: '2023-10-12',
                    provider: 'HeartCare Clinic (CL-001)',
                    title: 'Lab Request: Lipid Panel',
                    description: 'Pending results from Partner Lab.',
                    icon: Icons.science,
                    color: Colors.blueAccent,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem({
    required String date,
    required String provider,
    required String title,
    required String description,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(description),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(date, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                const SizedBox(width: 16),
                Icon(Icons.business, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(provider, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
              ],
            )
          ],
        ),
        isThreeLine: true,
      ),
    );
  }
}
