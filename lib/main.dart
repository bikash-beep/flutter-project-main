import 'package:flutter/material.dart';

import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/meal_detail_screen.dart';
import 'screens/search_screen.dart';
import 'services/meal_api.dart';
import 'widgets/about_dialog.dart';

void main() {
  runApp(const BikashKitchenApp());
}

class BikashKitchenApp extends StatefulWidget {
  const BikashKitchenApp({super.key});

  @override
  State<BikashKitchenApp> createState() => _BikashKitchenAppState();
}

class _BikashKitchenAppState extends State<BikashKitchenApp> {
  bool _isDark = false;

  ThemeData _theme(Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF9C3D33),
        brightness: brightness,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bikash Kitchen',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: MainShell(
        isDark: _isDark,
        onToggleDark: () => setState(() => _isDark = !_isDark),
      ),
    );
  }
}

/// App bar + bottom navigation with three tabs: Home, Search, Favorites.
class MainShell extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleDark;

  const MainShell({
    super.key,
    required this.isDark,
    required this.onToggleDark,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const List<String> _titles = [
    'Bikash Kitchen',
    'Search',
    'My Favorites',
  ];

  Future<void> _openRandomMeal() async {
    try {
      final meal = await MealApi().fetchRandomMeal();
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => MealDetailScreen(meal: meal)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not load a random recipe. Check your internet.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        actions: [
          if (_index == 0)
            IconButton(
              tooltip: 'Random meal',
              icon: const Icon(Icons.casino_outlined),
              onPressed: _openRandomMeal,
            ),
          IconButton(
            tooltip: 'Dark mode',
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode_outlined),
            onPressed: widget.onToggleDark,
          ),
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () => showAboutAppDialog(context),
          ),
        ],
      ),
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          SearchScreen(),
          FavoritesScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.grid_view), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: 'Favorites'),
        ],
      ),
    );
  }
}
