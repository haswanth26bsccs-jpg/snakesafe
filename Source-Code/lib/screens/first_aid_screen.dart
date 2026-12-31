import 'package:material_ui/material_ui.dart';

import '../core/snake_data.dart';
import '../theme/app_theme.dart';

class FirstAidScreen extends StatefulWidget {
  const FirstAidScreen({super.key});

  @override
  State<FirstAidScreen> createState() => _FirstAidScreenState();
}

class _FirstAidScreenState extends State<FirstAidScreen> {
  final Set<int> _checked = {};

  @override
  Widget build(BuildContext context) {
    final dos = SnakeData.firstAidSteps.where((s) => s.isDo).toList();
    final donts = SnakeData.firstAidSteps.where((s) => !s.isDo).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Snakebite First Aid')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.danger.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppTheme.danger.withValues(alpha: 0.4)),
            ),
            child: const Row(
              children: [
                Icon(Icons.priority_high_rounded, color: AppTheme.danger),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Every snakebite should be treated as a medical emergency until evaluated at a hospital.',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'DO — Immediate Checklist',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.safe,
                ),
          ),
          const SizedBox(height: 8),
          ...List.generate(dos.length, (i) {
            final step = dos[i];
            final done = _checked.contains(i);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: CheckboxListTile(
                value: done,
                onChanged: (v) => setState(() {
                  if (v == true) {
                    _checked.add(i);
                  } else {
                    _checked.remove(i);
                  }
                }),
                title: Text(
                  step.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    decoration: done ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(step.detail),
                activeColor: AppTheme.safe,
                controlAffinity: ListTileControlAffinity.leading,
              ),
            );
          }),
          const SizedBox(height: 16),
          Text(
            'DO NOT — Avoid These Myths',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.danger,
                ),
          ),
          const SizedBox(height: 8),
          ...donts.map(
            (step) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0x22C62828),
                  child: Icon(Icons.close_rounded, color: AppTheme.danger),
                ),
                title: Text(step.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(step.detail),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
