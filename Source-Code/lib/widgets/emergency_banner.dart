import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class EmergencyBanner extends StatelessWidget {
  const EmergencyBanner({
    super.key,
    required this.onFirstAidTap,
    required this.onHelplinesTap,
  });

  final VoidCallback onFirstAidTap;
  final VoidCallback onHelplinesTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFB71C1C), Color(0xFFD32F2F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.medical_services_outlined, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'Snakebite Emergency?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Keep the victim calm and still. Do NOT tie a tourniquet or cut the wound.',
            style: TextStyle(color: Colors.white70, height: 1.35),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppTheme.danger,
                ),
                onPressed: onFirstAidTap,
                icon: const Icon(Icons.healing_outlined),
                label: const Text('First Aid Steps'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white70),
                ),
                onPressed: onHelplinesTap,
                icon: const Icon(Icons.phone_in_talk_outlined),
                label: const Text('Helplines'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
