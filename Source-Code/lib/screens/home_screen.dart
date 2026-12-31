import 'package:material_ui/material_ui.dart';

import '../core/snake_data.dart';
import '../providers/sighting_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/risk_badge.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.provider,
    required this.onNavigate,
  });

  final SightingProvider provider;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.shield_outlined),
            SizedBox(width: 8),
            Text('SnakeSafe'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Emergency SOS',
            onPressed: () => onNavigate(4),
            icon: const Icon(Icons.emergency_outlined, color: AppTheme.danger),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: provider,
        builder: (context, _) {
          final recent = provider.sightings.take(3).toList();
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Emergency Banner
              Container(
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
                          onPressed: () => onNavigate(2),
                          icon: const Icon(Icons.healing_outlined),
                          label: const Text('First Aid Steps'),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white70),
                          ),
                          onPressed: () => onNavigate(4),
                          icon: const Icon(Icons.phone_in_talk_outlined),
                          label: const Text('Helplines'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Summary stats
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'Species Guide',
                      value: '${SnakeData.species.length}',
                      icon: Icons.menu_book_outlined,
                      color: scheme.primary,
                      onTap: () => onNavigate(1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      label: 'Sightings Logged',
                      value: '${provider.totalCount}',
                      icon: Icons.location_on_outlined,
                      color: AppTheme.warning,
                      onTap: () => onNavigate(3),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),

              Text(
                'Quick Actions',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.5,
                children: [
                  _ActionTile(
                    title: 'Identify Snake',
                    subtitle: 'Search & filter guide',
                    icon: Icons.search_rounded,
                    color: scheme.primary,
                    onTap: () => onNavigate(1),
                  ),
                  _ActionTile(
                    title: 'First Aid',
                    subtitle: 'Do\'s & Don\'ts checklist',
                    icon: Icons.health_and_safety_outlined,
                    color: AppTheme.danger,
                    onTap: () => onNavigate(2),
                  ),
                  _ActionTile(
                    title: 'Log Sighting',
                    subtitle: 'Save offline record',
                    icon: Icons.add_location_alt_outlined,
                    color: AppTheme.warning,
                    onTap: () => onNavigate(3),
                  ),
                  _ActionTile(
                    title: 'SOS Contacts',
                    subtitle: '108 / 112 / Poison Info',
                    icon: Icons.call_outlined,
                    color: const Color(0xFF0277BD),
                    onTap: () => onNavigate(4),
                  ),
                ],
              ),
              const SizedBox(height: 22),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Sightings',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () => onNavigate(3),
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
                        Icon(Icons.visibility_off_outlined, size: 32, color: scheme.outline),
                        const SizedBox(height: 8),
                        const Text('No sightings logged yet.'),
                        const SizedBox(height: 4),
                        Text(
                          'Tap "Log Sighting" to keep an offline field record.',
                          style: theme.textTheme.bodySmall,
                          textAlign: TextAlign.center,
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
                      title: Text(item.speciesName, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(item.location),
                      trailing: RiskBadge(isVenomous: item.isVenomous),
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
        borderRadius: BorderRadius.circular(18),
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
                    Text(
                      value,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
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
        borderRadius: BorderRadius.circular(18),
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
