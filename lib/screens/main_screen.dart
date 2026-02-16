import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'activities_screen.dart';
import 'schools_screen.dart';
import 'library_screen.dart';
import 'reading_screen.dart';
import 'housing_screen.dart';
import 'compass_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0; // Default to 'Activités'

  // Keys to serve as the Navigator for each tab
  final Map<int, GlobalKey<NavigatorState>> _navigatorKeys = {
    0: GlobalKey<NavigatorState>(),
    1: GlobalKey<NavigatorState>(),
    2: GlobalKey<NavigatorState>(),
    3: GlobalKey<NavigatorState>(),
    4: GlobalKey<NavigatorState>(),
    5: GlobalKey<NavigatorState>(),
  };

  void _onItemTapped(int index) {
    if (_selectedIndex == index) {
      // If tapping the active tab, pop to the first route of the stack
      _navigatorKeys[index]?.currentState?.popUntil((route) => route.isFirst);
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  /// Builds a Navigator for a specific tab index
  Widget _buildNavigator(int index, Widget child) {
    return Navigator(
      key: _navigatorKeys[index],
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => child,
        );
      },
    );
  }

  Future<bool> _onWillPop() async {
    final NavigatorState? currentNavigator =
        _navigatorKeys[_selectedIndex]?.currentState;

    // Check if the current tab's navigator can pop
    if (currentNavigator != null && currentNavigator.canPop()) {
      currentNavigator.pop();
      return false; // Prevent the app from exiting
    }

    // If we are on the first route of the specific tab, we can let the app exit
    // or implement custom behavior (like going back to a "Home" tab).
    // For now, we return true to allow app exit.
    return true;
  }

  @override
  Widget build(BuildContext context) {
    // List of screens, each wrapped in its own Navigator
    final List<Widget> screens = [
      _buildNavigator(0, const ActivitiesScreen()),
      _buildNavigator(1, const SchoolsScreen()),
      _buildNavigator(2, const LibraryScreen()),
      _buildNavigator(3, const ReadingScreen()),
      _buildNavigator(4, const HousingScreen()),
      _buildNavigator(5, const CompassScreen()),
    ];

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: screens,
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: const Color(0xFFE9ECEF), width: 1),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                LucideIcons.layoutGrid,
                'Activités',
                _selectedIndex == 0,
                0,
              ),
              _buildNavItem(
                LucideIcons.graduationCap,
                'Écoles',
                _selectedIndex == 1,
                1,
              ),
              _buildNavItem(
                LucideIcons.library,
                'Bibliothèque',
                _selectedIndex == 2,
                2,
              ),
              _buildNavItem(
                LucideIcons.bookOpen,
                'Lecture',
                _selectedIndex == 3,
                3,
              ),
              _buildNavItem(
                  LucideIcons.home, 'Logement', _selectedIndex == 4, 4),
              _buildNavItem(
                LucideIcons.compass,
                'Boussole',
                _selectedIndex == 5,
                5,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    bool isSelected,
    int index,
  ) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: isSelected
                ? BoxDecoration(
                    color: const Color(0xFFF1F3F5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFADB5BD)),
                  )
                : null,
            child: Icon(
              icon,
              size: 24,
              color: isSelected
                  ? const Color(0xFF228BE6)
                  : const Color(0xFF6C757D),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected
                  ? const Color(0xFF228BE6)
                  : const Color(0xFF495057),
            ),
          ),
        ],
      ),
    );
  }
}

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          title,
          style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
