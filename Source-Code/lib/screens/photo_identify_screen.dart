import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'guide_screen.dart';

/// Working screen for Photo-based Snake Identification & Upload.
/// Uses clear safety guidance reminding users never to approach a snake closely.
class PhotoIdentifyScreen extends StatefulWidget {
  const PhotoIdentifyScreen({super.key});

  @override
  State<PhotoIdentifyScreen> createState() => _PhotoIdentifyScreenState();
}

class _PhotoIdentifyScreenState extends State<PhotoIdentifyScreen> {
  String? _selectedSource;

  void _pickMock(String source) {
    setState(() => _selectedSource = source);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$source selected. Compare traits safely in the Snake Encyclopedia.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Photo Identification')),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.spaceMd),
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.spaceMd),
            decoration: BoxDecoration(
              color: AppTheme.amber.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              border: Border.all(color: AppTheme.amber.withValues(alpha: 0.45)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.warning_amber_rounded, color: AppTheme.amber),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Never approach a snake closely to take a photo. Automated ID is educational only and cannot guarantee venom safety.',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTheme.spaceLg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    _selectedSource == null
                        ? Icons.add_a_photo_outlined
                        : Icons.check_circle_outline,
                    size: 56,
                    color: _selectedSource == null
                        ? AppTheme.forestGreen
                        : AppTheme.safe,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _selectedSource == null
                        ? 'Upload or Capture a Snake Photo'
                        : 'Ready to Compare ($_selectedSource)',
                    style: theme.textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Take a zoomed photo from a safe distance or select an existing image from your gallery.',
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      FilledButton.icon(
                        onPressed: () => _pickMock('Camera'),
                        icon: const Icon(Icons.camera_alt_outlined),
                        label: const Text('Take Photo'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _pickMock('Gallery'),
                        icon: const Icon(Icons.photo_library_outlined),
                        label: const Text('Choose Gallery'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spaceMd),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0x1F1B5E20),
                child: Icon(Icons.menu_book_outlined, color: AppTheme.forestGreen),
              ),
              title: const Text('Compare in Snake Encyclopedia'),
              subtitle: const Text('Browse venom risk, habitat, and identifying traits offline.'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const GuideScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
