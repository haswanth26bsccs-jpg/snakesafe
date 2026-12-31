import 'package:material_ui/material_ui.dart';

import '../core/snake_data.dart';
import '../theme/app_theme.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Helplines')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.danger.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppTheme.danger.withValues(alpha: 0.4)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.emergency_outlined, color: AppTheme.danger),
                    SizedBox(width: 8),
                    Text(
                      'Dial Immediately on Suspected Bite',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Text(
                  'Always prefer a government or district hospital stocked with Anti-Snake Venom (ASV).',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...SnakeData.emergencyContacts.map(
            (contact) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                leading: const CircleAvatar(
                  backgroundColor: Color(0x22C62828),
                  child: Icon(Icons.phone_in_talk, color: AppTheme.danger),
                ),
                title: Text(
                  contact.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(contact.description),
                ),
                trailing: Chip(
                  label: Text(
                    contact.number,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Before Leaving for Hospital',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text('• Note the exact time of the bite.'),
                  const SizedBox(height: 4),
                  const Text('• Remove rings, bangles, watches, or tight shoes.'),
                  const SizedBox(height: 4),
                  const Text('• Keep the bitten limb immobilized and relaxed.'),
                  const SizedBox(height: 4),
                  const Text('• Bring any photo taken safely from a distance.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
