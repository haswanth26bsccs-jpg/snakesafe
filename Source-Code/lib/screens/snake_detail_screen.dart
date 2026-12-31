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
    final accent = switch (species.venomClassification) {
      SnakeVenomClassification.medicallySignificantVenomous => AppTheme.danger,
      SnakeVenomClassification.venomousClinicalSignificanceUncertain =>
        AppTheme.amber,
      SnakeVenomClassification.nonVenomous => theme.colorScheme.outline,
    };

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
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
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
                      RiskBadge(
                        isVenomous: species.isVenomous,
                        classification: species.venomClassification,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    species.description,
                    style: const TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.straighten, size: 16),
                        label: Text('Length: ${species.length}'),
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
                  Text(
                    'Venom classification',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(species.venomClassification.label),
                  const SizedBox(height: 6),
                  Text(species.venomClassification.explanation),
                  const SizedBox(height: 12),
                  Text(
                    'Classification reference: ${species.classificationSource}',
                    style: theme.textTheme.bodySmall,
                  ),
                  if (species.classificationSourceUrl != null) ...[
                    const SizedBox(height: 4),
                    SelectableText(
                      species.classificationSourceUrl!,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                  const SizedBox(height: 8),
                  SelectableText(
                    'Taxonomy reference: The Reptile Database\n${species.taxonomySourceUrl}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.amber.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppTheme.amber.withValues(alpha: 0.4)),
            ),
            child: const Text(
              'A catalogue profile is not a confirmed identification of a snake in front of you. A photograph cannot prove a snake is harmless or safe to approach. Never touch or handle a wild snake.',
              style: TextStyle(fontWeight: FontWeight.w600),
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
                    'Habitat',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...species.traits.map(
                    (trait) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: accent,
                          ),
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
                  species.isVenomous
                      ? Icons.warning_amber_rounded
                      : Icons.info_outline,
                  color: accent,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Emergency Guidance',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: accent,
                        ),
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
