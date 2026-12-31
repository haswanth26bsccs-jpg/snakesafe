import 'package:material_ui/material_ui.dart';

import '../models/snake_species.dart';
import '../theme/app_theme.dart';

class RiskBadge extends StatelessWidget {
  const RiskBadge({
    super.key,
    required this.isVenomous,
    this.classification,
    this.label,
  });

  final bool isVenomous;
  final SnakeVenomClassification? classification;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = switch (classification) {
      SnakeVenomClassification.medicallySignificantVenomous => AppTheme.danger,
      SnakeVenomClassification.venomousClinicalSignificanceUncertain =>
        AppTheme.amber,
      SnakeVenomClassification.nonVenomous => theme.colorScheme.outline,
      null => isVenomous ? AppTheme.danger : theme.colorScheme.outline,
    };
    final icon = switch (classification) {
      SnakeVenomClassification.medicallySignificantVenomous =>
        Icons.warning_amber_rounded,
      SnakeVenomClassification.venomousClinicalSignificanceUncertain =>
        Icons.help_outline_rounded,
      SnakeVenomClassification.nonVenomous => Icons.info_outline,
      null => isVenomous ? Icons.warning_amber_rounded : Icons.info_outline,
    };
    final text =
        label ??
        classification?.badgeLabel ??
        (isVenomous ? 'Venomous' : 'Non-venomous');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
