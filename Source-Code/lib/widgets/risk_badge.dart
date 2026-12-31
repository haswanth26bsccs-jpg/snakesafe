import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class RiskBadge extends StatelessWidget {
  const RiskBadge({
    super.key,
    required this.isVenomous,
    this.label,
  });

  final bool isVenomous;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final color = isVenomous ? AppTheme.danger : AppTheme.safe;
    final text = label ?? (isVenomous ? 'Venomous' : 'Non-Venomous');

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
          Icon(
            isVenomous ? Icons.warning_amber_rounded : Icons.verified_user_outlined,
            size: 14,
            color: color,
          ),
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
