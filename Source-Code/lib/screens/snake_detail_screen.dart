import 'package:material_ui/material_ui.dart';

import '../models/snake_species.dart';
import '../theme/app_theme.dart';
import '../widgets/risk_badge.dart';

class SnakeDetailScreen extends StatelessWidget {
  const SnakeDetailScreen({super.key, required this.species});

  final SnakeSpecies species;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = species.isVenomous ? AppTheme.danger : AppTheme.safe;

    return Scaffold(
      appBar: AppBar(title: Text(species.commonName)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              species.commonName,
                              style: theme.textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              species.scientificName,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontStyle: FontStyle.italic,
                                color: theme.colorScheme.outline,
                              ),
                            ),
                          ],
                        ),
                      ),
                      RiskBadge(isVenomous: species.isVenomous),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(species.description, style: const TextStyle(height: 1.45)),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.straighten, size: 16),
                        label: Text('Length: ${species.length}'),
                      ),
                      Chip(
                        avatar: Icon(Icons.shield_outlined, size: 16, color: accent),
                        label: Text('Risk: ${species.riskLevel}'),
                      ),
                    ],
                  ),
                ],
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
                  Text('Habitat', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(species.habitat),
                ],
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
                    'Key Identifying Traits',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ...species.traits.map(
                    (trait) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline, size: 18, color: accent),
                          const SizedBox(width: 8),
                          Expanded(child: Text(trait)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: accent.withValues(alpha: 0.4)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  species.isVenomous ? Icons.warning_amber_rounded : Icons.info_outline,
                  color: accent,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Emergency Guidance',
                        style: TextStyle(fontWeight: FontWeight.bold, color: accent),
                      ),
                      const SizedBox(height: 4),
                      Text(species.emergencyNote),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
