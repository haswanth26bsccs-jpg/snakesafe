import 'package:material_ui/material_ui.dart';

import '../providers/sighting_provider.dart';
import '../theme/app_theme.dart';
import 'first_aid_screen.dart';
import 'sightings_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
    required this.onReplayOnboarding,
    required this.sightingProvider,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final VoidCallback onReplayOnboarding;
  final SightingProvider sightingProvider;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings & Tools')),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.spaceMd),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Appearance',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(value: ThemeMode.system, label: Text('System')),
                      ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                      ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                    ],
                    selected: {themeMode},
                    onSelectionChanged: (set) => onThemeModeChanged(set.first),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spaceMd),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.history_outlined, color: AppTheme.amber),
                  title: const Text('Identification & Sighting History'),
                  subtitle: Text('${sightingProvider.totalCount} saved offline records'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SightingsScreen(provider: sightingProvider),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.healing_outlined, color: AppTheme.danger),
                  title: const Text('Snakebite First Aid Guide'),
                  subtitle: const Text('Interactive Do\'s & Don\'ts checklist'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const FirstAidScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline, color: AppTheme.forestGreen),
                  title: const Text('View Safety Onboarding'),
                  subtitle: const Text('Review photo ID limitations & app intro'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: onReplayOnboarding,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
