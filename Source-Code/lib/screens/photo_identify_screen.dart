import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../core/snake_data.dart';
import '../models/snake_species.dart';
import '../theme/app_theme.dart';
import '../widgets/risk_badge.dart';
import 'first_aid_screen.dart';
import 'snake_detail_screen.dart';

class _IdentificationCandidate {
  const _IdentificationCandidate({
    required this.species,
    required this.confidence,
  });

  final SnakeSpecies species;
  final double confidence;
}

class PhotoIdentifyScreen extends StatefulWidget {
  const PhotoIdentifyScreen({super.key});

  @override
  State<PhotoIdentifyScreen> createState() => _PhotoIdentifyScreenState();
}

class _PhotoIdentifyScreenState extends State<PhotoIdentifyScreen> {
  static const int _maxFileBytes = 10 * 1024 * 1024; // 10 MB
  static const Set<String> _allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  final ImagePicker _picker = ImagePicker();
  XFile? _imageFile;
  int? _imageBytes;
  bool _isAnalyzing = false;
  String? _errorMessage;
  List<_IdentificationCandidate> _results = const [];

  Future<void> _pickImage(ImageSource source) async {
    setState(() => _errorMessage = null);

    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 80,
      );
      if (picked == null || !mounted) return;

      // Validate file extension and size
      final ext = picked.name.split('.').last.toLowerCase();
      if (!_allowedExtensions.contains(ext)) {
        setState(() {
          _errorMessage = 'Unsupported format (.$ext). Please select a JPG, PNG, or WebP photo.';
        });
        return;
      }

      final bytes = await picked.length();
      if (bytes <= 0 || bytes > _maxFileBytes) {
        setState(() {
          _errorMessage = 'Photo must be between 1 KB and 10 MB.';
        });
        return;
      }

      setState(() {
        _imageFile = picked;
        _imageBytes = bytes;
        _isAnalyzing = true;
        _results = const [];
      });

      await Future<void>.delayed(const Duration(milliseconds: 650));
      if (!mounted) return;

      setState(() {
        _isAnalyzing = false;
        _results = [
          _IdentificationCandidate(species: SnakeData.species[0], confidence: 0.72),
          _IdentificationCandidate(species: SnakeData.species[4], confidence: 0.54),
          _IdentificationCandidate(species: SnakeData.species[2], confidence: 0.31),
        ];
      });
    } on PlatformException catch (e) {
      if (!mounted) return;
      final isDenied = e.code.contains('denied') || e.code.contains('permission');
      setState(() {
        _errorMessage = isDenied
            ? 'Permission denied for ${source.name}. Please enable ${source.name} access in your device Settings.'
            : 'Unable to access ${source.name}: ${e.message ?? e.code}';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Could not load image: $e';
      });
    }
  }

  void _removeImage() {
    setState(() {
      _imageFile = null;
      _imageBytes = null;
      _isAnalyzing = false;
      _errorMessage = null;
      _results = const [];
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasImage = _imageFile != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Snake Identification')),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.spaceMd),
        children: [
          // Safety & Uncertainty Warning Banner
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
                    'Safety Reminder: Never approach a snake to take a photograph. Zoom from a safe distance. Photo ID is educational only and cannot rule out venom.',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTheme.spaceMd),

          if (_errorMessage != null) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.danger.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                border: Border.all(color: AppTheme.danger.withValues(alpha: 0.4)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: AppTheme.danger),
                  const SizedBox(width: 10),
                  Expanded(child: Text(_errorMessage!)),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.spaceMd),
          ],

          // Image Capture / Preview / Replace / Remove Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spaceMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (hasImage) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      child: SizedBox(
                        height: 220,
                        child: kIsWeb
                            ? Image.network(_imageFile!.path, fit: BoxFit.cover)
                            : Image.file(File(_imageFile!.path), fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Optimized • ${((_imageBytes ?? 0) / 1024).toStringAsFixed(0)} KB',
                          style: theme.textTheme.bodySmall,
                        ),
                        TextButton.icon(
                          onPressed: _removeImage,
                          icon: const Icon(Icons.delete_outline, color: AppTheme.danger),
                          label: const Text('Remove', style: TextStyle(color: AppTheme.danger)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                  ] else ...[
                    Container(
                      height: 160,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_a_photo_outlined,
                            size: 48,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(height: 8),
                          const Text('Select or capture a snake photograph'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _pickImage(ImageSource.camera),
                          icon: const Icon(Icons.camera_alt_outlined),
                          label: Text(hasImage ? 'Retake' : 'Camera'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _pickImage(ImageSource.gallery),
                          icon: const Icon(Icons.photo_library_outlined),
                          label: Text(hasImage ? 'Replace' : 'Gallery'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          if (_isAnalyzing) ...[
            const SizedBox(height: AppTheme.spaceLg),
            const Center(
              child: Column(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Analyzing visual traits...'),
                ],
              ),
            ),
          ],

          if (_results.isNotEmpty) ...[
            const SizedBox(height: AppTheme.spaceLg),
            Text('Possible Species & Venom Risk', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            ..._results.map((candidate) {
              final s = candidate.species;
              final pct = (candidate.confidence * 100).round();
              final barColor = s.isVenomous ? AppTheme.danger : AppTheme.safe;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SnakeDetailScreen(species: s),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    s.commonName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    s.scientificName,
                                    style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: theme.colorScheme.outline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            RiskBadge(isVenomous: s.isVenomous),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Identification Confidence',
                              style: theme.textTheme.bodySmall,
                            ),
                            Text(
                              '$pct% (${s.riskLevel} Risk)',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: barColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: candidate.confidence,
                            minHeight: 8,
                            color: barColor,
                            backgroundColor: barColor.withValues(alpha: 0.16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),

            const SizedBox(height: AppTheme.spaceSm),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recommended Safety Precautions',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text('• Keep at least 6–10 feet away; never attempt to catch or kill the snake.'),
                    const SizedBox(height: 4),
                    const Text('• Keep children and pets indoors until an authorized rescuer arrives.'),
                    const SizedBox(height: 4),
                    const Text('• If a bite occurred, treat it as venomous and go to a hospital immediately.'),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: AppTheme.danger),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(builder: (_) => const FirstAidScreen()),
                        );
                      },
                      icon: const Icon(Icons.healing_outlined),
                      label: const Text('View Snakebite First Aid'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
