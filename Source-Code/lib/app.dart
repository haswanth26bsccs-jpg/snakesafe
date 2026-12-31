import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'providers/sighting_provider.dart';
import 'screens/emergency_screen.dart';
import 'screens/first_aid_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/sightings_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

enum _AppStage { splash, onboarding, home }

class SnakeSafeApp extends StatefulWidget {
  const SnakeSafeApp({super.key});

  @override
  State<SnakeSafeApp> createState() => _SnakeSafeAppState();
}

class _SnakeSafeAppState extends State<SnakeSafeApp> {
  static const _onboardingKey = 'snakesafe_onboarding_done_v1';

  final ThemeMode _themeMode = ThemeMode.system;
  late final SightingProvider _sightingProvider;
  int _selectedIndex = 0;
  _AppStage _stage = _AppStage.splash;
  bool _onboardingDone = false;

  @override
  void initState() {
    super.initState();
    _sightingProvider = SightingProvider()..load();
    _checkOnboarding();
  }

  Future<void> _checkOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    _onboardingDone = prefs.getBool(_onboardingKey) ?? false;
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
    if (!mounted) return;
    setState(() {
      _onboardingDone = true;
      _stage = _AppStage.home;
    });
  }

  @override
  void dispose() {
    _sightingProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        provider: _sightingProvider,
        onNavigate: (index) => setState(() => _selectedIndex = index),
      ),
      const GuideScreen(),
      const FirstAidScreen(),
      SightingsScreen(provider: _sightingProvider),
      const EmergencyScreen(),
    ];

    final Widget activeView = switch (_stage) {
      _AppStage.splash => SplashScreen(
          onFinished: () {
            if (!mounted) return;
            setState(() {
              _stage = _onboardingDone ? _AppStage.home : _AppStage.onboarding;
            });
          },
        ),
      _AppStage.onboarding => OnboardingScreen(onComplete: _completeOnboarding),
      _AppStage.home => Scaffold(
          body: IndexedStack(index: _selectedIndex, children: destinations),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book),
                label: 'Guide',
              ),
              NavigationDestination(
                icon: Icon(Icons.healing_outlined),
                selectedIcon: Icon(Icons.healing),
                label: 'First Aid',
              ),
              NavigationDestination(
                icon: Icon(Icons.location_on_outlined),
                selectedIcon: Icon(Icons.location_on),
                label: 'Sightings',
              ),
              NavigationDestination(
                icon: Icon(Icons.emergency_outlined),
                selectedIcon: Icon(Icons.emergency),
                label: 'SOS',
              ),
            ],
          ),
        ),
    };

    return MaterialApp(
      title: 'SnakeSafe',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: activeView,
    );
  }
}
