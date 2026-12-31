import 'package:material_ui/material_ui.dart';

import '../core/snake_data.dart';
import '../theme/app_theme.dart';
import '../widgets/risk_badge.dart';
import 'snake_detail_screen.dart';

class GuideScreen extends StatefulWidget {
  const GuideScreen({super.key});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  String _query = '';
  String _filter = 'All'; // 'All', 'Venomous', 'Non-Venomous'

  @override
  Widget build(BuildContext context) {
    final filtered = SnakeData.species.where((s) {
      final matchesFilter = switch (_filter) {
        'Venomous' => s.isVenomous,
        'Non-Venomous' => !s.isVenomous,
        _ => true,
      };
      final q = _query.trim().toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          s.commonName.toLowerCase().contains(q) ||
          s.scientificName.toLowerCase().contains(q) ||
          s.habitat.toLowerCase().contains(q);
      return matchesFilter && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Snake Identification Guide')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SearchBar(
              hintText: 'Search species, scientific name, habitat...',
              leading: const Icon(Icons.search),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: ['All', 'Venomous', 'Non-Venomous'].map((label) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(label),
                    selected: _filter == label,
                    onSelected: (_) => setState(() => _filter = label),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('No matching species found.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final species = filtered[index];
                      final accent = species.isVenomous
                          ? AppTheme.danger
                          : Theme.of(context).colorScheme.outline;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: CircleAvatar(
                            backgroundColor: accent.withValues(alpha: 0.14),
                            child: Icon(Icons.pets_outlined, color: accent),
                          ),
                          title: Text(
                            species.commonName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  species.scientificName,
                                  style: const TextStyle(
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                RiskBadge(
                                  isVenomous: species.isVenomous,
                                  classification: species.venomClassification,
                                ),
                              ],
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    SnakeDetailScreen(species: species),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
