import 'package:material_ui/material_ui.dart';

import '../providers/sighting_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/risk_badge.dart';

class SightingsScreen extends StatelessWidget {
  const SightingsScreen({super.key, required this.provider});

  final SightingProvider provider;

  void _showAddDialog(BuildContext context) {
    final speciesController = TextEditingController();
    final locationController = TextEditingController();
    final notesController = TextEditingController();
    bool isVenomous = false;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                8,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Log Snake Sighting',
                      style: Theme.of(ctx)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: speciesController,
                      decoration: const InputDecoration(
                        labelText: 'Species / Description *',
                        hintText: 'e.g., Indian Cobra or unknown brown snake',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: locationController,
                      decoration: const InputDecoration(
                        labelText: 'Location / Landmark',
                        hintText: 'e.g., Near north paddy field',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: notesController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Notes (optional)',
                        hintText: 'Behavior, size, time of day...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Suspected Venomous'),
                      value: isVenomous,
                      activeThumbColor: AppTheme.danger,
                      onChanged: (v) => setModalState(() => isVenomous = v),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () async {
                        if (speciesController.text.trim().isEmpty) {
                          return;
                        }
                        await provider.addSighting(
                          speciesName: speciesController.text,
                          location: locationController.text,
                          notes: notesController.text,
                          isVenomous: isVenomous,
                        );
                        if (ctx.mounted) {
                          Navigator.of(ctx).pop();
                        }
                      },
                      icon: const Icon(Icons.save_outlined),
                      label: const Text('Save Sighting'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _formatDate(DateTime dt) {
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '${dt.year}-$m-$d $h:$min';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sighting Log')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Log Sighting'),
      ),
      body: ListenableBuilder(
        listenable: provider,
        builder: (context, _) {
          final items = provider.sightings;
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.note_add_outlined,
                      size: 56,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'No sightings recorded yet',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'All records are stored locally on your device for offline access.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final s = items[index];
              final color = s.isVenomous ? AppTheme.danger : AppTheme.safe;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: color.withValues(alpha: 0.14),
                            child: Icon(Icons.pets_outlined, color: color),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.speciesName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  '${s.location} • ${_formatDate(s.timestamp)}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Delete',
                            onPressed: () => provider.removeSighting(s.id),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                      if (s.notes.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(s.notes),
                      ],
                      const SizedBox(height: 8),
                      RiskBadge(isVenomous: s.isVenomous),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
