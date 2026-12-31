import 'package:material_ui/material_ui.dart';

import '../core/snake_data.dart';
import '../providers/sighting_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/emergency_banner.dart';
import '../widgets/risk_badge.dart';
import '../widgets/snakesafe_logo.dart';
import 'first_aid_screen.dart';
import 'sightings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.provider,
    required this.onNavigate,
  });

  final SightingProvider provider;
  final ValueChanged<int> onNavigate;

  void _openFirstAid(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const FirstAidScreen()),
    );
  }

  void _openHistory(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => SightingsScreen(provider: provider)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            SnakeSafeLogo(size: 32),
            SizedBox(width: 10),
            Text('SnakeSafe'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Emergency Rescue',
            onPressed: () => onNavigate(2),
            icon: const Icon(Icons.emergency_outlined, color: AppTheme.danger),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: provider,
        builder: (context, _) {
          final recent = provider.sightings.take(3).toList();
          return ListView(
            padding: const EdgeInsets.all(AppTheme.spaceMd),
            children: [
              EmergencyBanner(
                onFirstAidTap: () => _openFirstAid(context),
                onHelplinesTap: () => onNavigate(2),
              ),
              const SizedBox(height: AppTheme.spaceMd),

              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'Encyclopedia',
                      value: '${SnakeData.species.length}',
                      icon: Icons.menu_book_outlined,
                      color: AppTheme.forestGreen,
                      onTap: () => onNavigate(3),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      label: 'Sightings Logged',
                      value: '${provider.totalCount}',
                      icon: Icons.history_outlined,
                      color: AppTheme.amber,
                      onTap: () => _openHistory(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.spaceLg),

              Text('Quick Actions', style: theme.textTheme.titleMedium),
              const SizedBox(height: 10),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.42,
                children: [
                  _ActionTile(
                    title: 'Identify Snake',
                    subtitle: 'Camera or gallery',
                    icon: Icons.camera_alt_outlined,
                    color: AppTheme.forestGreen,
                    onTap: () => onNavigate(1),
                  ),
                  _ActionTile(
                    title: 'Nearby Rescuers',
                    subtitle: 'Forest rescue & 1926',
                    icon: Icons.support_agent_outlined,
                    color: const Color(0xFF0277BD),
                    onTap: () => onNavigate(2),
                  ),
                  _ActionTile(
                    title: 'First Aid',
                    subtitle: 'Do\'s & Don\'ts checklist',
                    icon: Icons.health_and_safety_outlined,
                    color: AppTheme.danger,
                    onTap: () => _openFirstAid(context),
                  ),
                  _ActionTile(
                    title: 'Encyclopedia',
                    subtitle: 'Offline snake profiles',
                    icon: Icons.menu_book_outlined,
                    color: AppTheme.safe,
                    onTap: () => onNavigate(3),
                  ),
                  _ActionTile(
                    title: 'Sighting History',
                    subtitle: 'Log & view records',
                    icon: Icons.history_outlined,
                    color: AppTheme.amber,
                    onTap: () => _openHistory(context),
                  ),
                  _ActionTile(
                    title: 'Emergency SOS',
                    subtitle: '108 / 112 / Poison Info',
                    icon: Icons.call_outlined,
                    color: AppTheme.danger,
                    onTap: () => onNavigate(2),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.spaceLg),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Recent Identification History', style: theme.textTheme.titleMedium),
                  TextButton(
                    onPressed: () => _openHistory(context),
                    child: const Text('View all'),
                  ),
                ],
              ),
              if (recent.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(Icons.history_toggle_off, size: 32, color: scheme.outline),
                        const SizedBox(height: 8),
                        const Text('No recent sightings or identifications yet.'),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: () => _openHistory(context),
                          icon: const Icon(Icons.add_location_alt_outlined),
                          label: const Text('Log a Sighting'),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...recent.map(
                  (item) => Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: (item.isVenomous ? AppTheme.danger : AppTheme.safe)
                            .withValues(alpha: 0.14),
                        child: Icon(
                          Icons.pets_outlined,
                          color: item.isVenomous ? AppTheme.danger : AppTheme.safe,
                        ),
                      ),
                      title: Text(
                        item.speciesName,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(item.location),
                      trailing: RiskBadge(isVenomous: item.isVenomous),
                      onTap: () => _openHistory(context),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.14),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(value, style: Theme.of(context).textTheme.headlineSmall),
                    Text(
                      label,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 26),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
