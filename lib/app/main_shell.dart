import 'package:cinescope/features/movies/presentation/browse_screen.dart';
import 'package:cinescope/features/movies/presentation/home_screen.dart';
import 'package:cinescope/features/movies/presentation/search_screen.dart';
import 'package:cinescope/features/settings/presentation/settings_screen.dart';
import 'package:cinescope/features/watched/presentation/watched_screen.dart';
import 'package:cinescope/features/watchlist/presentation/watchlist_screen.dart';
import 'package:flutter/material.dart';

/// Root shell after login — 5-tab bottom navigation.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _titles = [
    'CineScope',
    'Browse',
    'My Watchlist',
    'Watched',
    'Settings',
  ];

  static const _screens = [
    HomeScreen(),
    BrowseScreen(),
    WatchlistScreen(),
    WatchedScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        actions: [
          if (_currentIndex == 0)
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                );
              },
            ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Browse'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Watchlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: 'Watched',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
