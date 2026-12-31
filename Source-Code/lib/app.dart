import 'package:material_ui/material_ui.dart';

import 'providers/sighting_provider.dart';
import 'screens/emergency_screen.dart';
import 'screens/first_aid_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/home_screen.dart';
import 'screens/sightings_screen.dart';
import 'theme/app_theme.dart';

class SnakeSafeApp extends StatefulWidget {
  const SnakeSafeApp({super.key});

  @override
  State<SnakeSafeApp> createState() => _SnakeSafeAppState();
}

class _SnakeSafeAppState extends State<SnakeSafeApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  late final SightingProvider _sightingProvider;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _sightingProvider = SightingProvider()..load();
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

    return MaterialApp(
      title: 'SnakeSafe',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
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
    );
  }
}
