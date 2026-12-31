import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../models/snake_species.dart';
import '../services/snake_identification_service.dart';
import '../theme/app_theme.dart';
import '../widgets/risk_badge.dart';
import 'first_aid_screen.dart';
import 'snake_detail_screen.dart';

class PhotoIdentifyScreen extends StatefulWidget {
  const PhotoIdentifyScreen({super.key, this.identificationService});

  final SnakeIdentificationService? identificationService;

  @override
  State<PhotoIdentifyScreen> createState() => _PhotoIdentifyScreenState();
}

class _PhotoIdentifyScreenState extends State<PhotoIdentifyScreen> {
  static const int _maxFileBytes = 10 * 1024 * 1024; // 10 MB
  static const Set<String> _allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  final ImagePicker _picker = ImagePicker();
  late final SnakeIdentificationService _identificationService;

  XFile? _imageFile;
  int? _imageBytes;
  bool _isAnalyzing = false;
  String? _errorMessage;
  SnakeIdResult? _result;

  @override
  void initState() {
    super.initState();
    _identificationService =
        widget.identificationService ?? createSnakeIdentificationService();
  }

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
          _errorMessage =
              'Unsupported format (.$ext). Please select a JPG, PNG, or WebP photo.';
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
        _result = null;
      });

      final result = await _identificationService.identify(picked);
      if (!mounted) return;

      setState(() {
        _isAnalyzing = false;
        _result = result;
      });
    } on PlatformException catch (e) {
      if (!mounted) return;
      final isDenied =
          e.code.contains('denied') || e.code.contains('permission');
      setState(() {
        _isAnalyzing = false;
        _errorMessage = isDenied
            ? 'Permission denied for ${source.name}. Please enable ${source.name} access in your device Settings.'
            : 'Unable to access ${source.name}: ${e.message ?? e.code}';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isAnalyzing = false;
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
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasImage = _imageFile != null;
    final result = _result;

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
                    'Safety Reminder: Image matches can be wrong because species may look alike and photos may be unclear. A match score does not establish venom risk. A photograph cannot prove a snake is harmless or safe to approach. Never approach or handle a snake to identify it.',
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
                border: Border.all(
                  color: AppTheme.danger.withValues(alpha: 0.4),
                ),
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
                            : Image.file(
                                File(_imageFile!.path),
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Optimized - ${((_imageBytes ?? 0) / 1024).toStringAsFixed(0)} KB',
                          style: theme.textTheme.bodySmall,
                        ),
                        TextButton.icon(
                          onPressed: _removeImage,
                          icon: const Icon(
                            Icons.delete_outline,
                            color: AppTheme.danger,
                          ),
                          label: const Text(
                            'Remove',
                            style: TextStyle(color: AppTheme.danger),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                  ] else ...[
                    Container(
                      height: 160,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.4),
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
                  Text('Analyzing photo...'),
                ],
              ),
            ),
          ],

          if (!_isAnalyzing && result != null) ...[
            const SizedBox(height: AppTheme.spaceLg),
            _ResultStatusBanner(result: result, hasPhoto: hasImage),
            const SizedBox(height: AppTheme.spaceMd),

            if (result.isSuccess) ...[
              Text(
                'Possible Matches (${result.providerName})',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Similar-looking species can be confused. This score is not certainty about species identity or venom risk; get expert confirmation and never approach the snake.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.outline,
                ),
              ),
              const SizedBox(height: 10),
              ...result.candidates.map(
                (candidate) => _CandidateCard(candidate: candidate),
              ),
            ],

            if (result.isUnavailable) ...[
              _SampleDemoSection(hasPhoto: hasImage),
            ],

            if (!result.isSuccess) const SizedBox(height: AppTheme.spaceSm),

            const SizedBox(height: AppTheme.spaceSm),
            _SafetyPrecautionsCard(),
          ],

          if (!_isAnalyzing && result == null && !hasImage) ...[
            const SizedBox(height: AppTheme.spaceLg),
            _SampleDemoSection(hasPhoto: false),
            const SizedBox(height: AppTheme.spaceMd),
            _SafetyPrecautionsCard(),
          ],
        ],
      ),
    );
  }
}

class _ResultStatusBanner extends StatelessWidget {
  const _ResultStatusBanner({required this.result, required this.hasPhoto});

  final SnakeIdResult result;
  final bool hasPhoto;

  @override
  Widget build(BuildContext context) {
    final Color color;
    final IconData icon;
    final String title;

    switch (result.status) {
      case SnakeIdStatus.success:
        color = AppTheme.forestGreen;
        icon = Icons.verified_outlined;
        title = 'Possible photo match';
      case SnakeIdStatus.unavailable:
        color = AppTheme.amber;
        icon = Icons.info_outline;
        title = 'Automatic identification unavailable';
      case SnakeIdStatus.failure:
        color = AppTheme.danger;
        icon = Icons.error_outline;
        title = 'Identification could not be completed';
    }

    return Container(
      padding: const EdgeInsets.all(AppTheme.spaceMd),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(result.message),
                if (result.isUnavailable && hasPhoto) ...[
                  const SizedBox(height: 6),
                  const Text(
                    'No identification was generated for your uploaded photo.',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SampleDemoSection extends StatelessWidget {
  const _SampleDemoSection({required this.hasPhoto});

  final bool hasPhoto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final samples = sampleIdentificationDemonstrations();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Sample demonstration', style: theme.textTheme.titleMedium),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppTheme.amber.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: AppTheme.amber.withValues(alpha: 0.5),
                ),
              ),
              child: const Text(
                'NOT FROM YOUR PHOTO',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.amber,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          hasPhoto
              ? 'Because no verified AI model or authorized API is configured, the app cannot identify your uploaded photo. The examples below are fixed sample demonstrations only (for learning how results look) and are not based on your image.'
              : 'No verified AI model or authorized API is configured. The examples below are fixed sample demonstrations only (for learning how results look). They are not generated from any photo.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
        const SizedBox(height: 10),
        ...samples.map(
          (candidate) => _CandidateCard(candidate: candidate, isSample: true),
        ),
      ],
    );
  }
}

class _CandidateCard extends StatelessWidget {
  const _CandidateCard({required this.candidate, this.isSample = false});

  final SnakeIdCandidate candidate;
  final bool isSample;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final SnakeSpecies s = candidate.species;
    final pct = (candidate.confidence * 100).round();
    final barColor = switch (s.venomClassification) {
      SnakeVenomClassification.medicallySignificantVenomous => AppTheme.danger,
      SnakeVenomClassification.venomousClinicalSignificanceUncertain =>
        AppTheme.amber,
      SnakeVenomClassification.nonVenomous => theme.colorScheme.outline,
    };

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
                  RiskBadge(
                    isVenomous: s.isVenomous,
                    classification: s.venomClassification,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isSample
                        ? 'Sample confidence (demo only)'
                        : 'Model match score',
                    style: theme.textTheme.bodySmall,
                  ),
                  Text('$pct%'),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                s.venomClassification.label,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: barColor,
                ),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: candidate.confidence.clamp(0.0, 1.0),
                  minHeight: 8,
                  color: barColor,
                  backgroundColor: barColor.withValues(alpha: 0.16),
                ),
              ),
              if (isSample) ...[
                const SizedBox(height: 8),
                Text(
                  'Sample only - not derived from an uploaded photo.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.amber,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SafetyPrecautionsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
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
            const Text(
              '- Keep at least 6-10 feet away; never attempt to catch or kill the snake.',
            ),
            const SizedBox(height: 4),
            const Text(
              '- Keep children and pets indoors until an authorized rescuer arrives.',
            ),
            const SizedBox(height: 4),
            const Text(
              '- If a bite occurred, treat it as venomous and go to a hospital immediately.',
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: AppTheme.danger),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const FirstAidScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.healing_outlined),
              label: const Text('View Snakebite First Aid'),
            ),
          ],
        ),
      ),
    );
  }
}
