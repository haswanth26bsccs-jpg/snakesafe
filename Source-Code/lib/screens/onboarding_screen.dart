import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/snakesafe_logo.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.icon,
    required this.accent,
    required this.title,
    required this.description,
    this.bullets = const [],
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String description;
  final List<String> bullets;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onComplete});

  final VoidCallback onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _currentIndex = 0;

  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      icon: Icons.shield_outlined,
      accent: AppTheme.forestGreen,
      title: 'Welcome to SnakeSafe',
      description:
          'Your offline-first field companion for safer snake encounters and rapid emergency response.',
      bullets: [
        'Offline snake identification guide with venom risk badges',
        'Step-by-step snakebite first-aid Do\'s & Don\'ts checklist',
        'Emergency helplines (108, 112, 1800-116-117, 1926)',
        'Local sighting log stored privately on your device',
      ],
    ),
    _OnboardingPageData(
      icon: Icons.warning_amber_rounded,
      accent: AppTheme.amber,
      title: 'Photo ID Limitations',
      description:
          'Photo-based snake identification is for educational guidance only and must never replace medical or expert judgment.',
      bullets: [
        'Poor lighting, angle, or distance can cause misidentification',
        'Harmless and venomous species often look very similar',
        'Never approach a snake closely to take a photograph',
        'When in doubt after a bite, always go to a hospital immediately',
      ],
    ),
    _OnboardingPageData(
      icon: Icons.lock_open_rounded,
      accent: AppTheme.safe,
      title: 'No Account Required',
      description:
          'Start using SnakeSafe immediately — no sign-up, login, or internet connection needed.',
      bullets: [
        'Instant access to all guides and emergency numbers',
        'Your sighting records remain offline on your phone',
        'Designed for rural areas, trails, and low-connectivity zones',
      ],
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLast = _currentIndex == _pages.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            SnakeSafeLogo(size: 30),
            SizedBox(width: 8),
            Text('SnakeSafe'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: widget.onComplete,
            child: const Text('Skip'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (context, index) {
                final page = _pages[index];
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: page.accent.withValues(alpha: 0.14),
                        child: Icon(page.icon, size: 46, color: page.accent),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        page.title,
                        style: theme.textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        page.description,
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: page.bullets
                                .map(
                                  (b) => Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 6),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(Icons.check_circle, size: 18, color: page.accent),
                                        const SizedBox(width: 10),
                                        Expanded(child: Text(b)),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pages.length, (i) {
                    final active = i == _currentIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: active ? 24 : 8,
                      decoration: BoxDecoration(
                        color: active ? AppTheme.forestGreen : theme.colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _next,
                    child: Text(isLast ? 'Continue Without Account' : 'Next'),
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
