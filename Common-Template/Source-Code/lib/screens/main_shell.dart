import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import 'bookmarks_screen.dart';
import 'checklist_screen.dart';
import 'emergency_screen.dart';
import 'global_search_screen.dart';
import 'guides_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'quiz_screen.dart';

/// Root scaffold hosting Cashora's 5-tab bottom navigation shell with smooth
/// transitions and preserved screen state across switches.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    AppConstants.appName,
    'Learn',
    'Safety Quiz',
    'Bookmarks',
    'Profile',
  ];

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(
        onNavigateTab: _onDestinationSelected,
        onOpenChecklist: _openChecklist,
        onOpenEmergency: _openEmergency,
      ),
      const GuidesScreen(),
      const QuizScreen(),
      BookmarksScreen(onBrowseLearn: () => _onDestinationSelected(1)),
      ProfileScreen(
        onOpenChecklist: _openChecklist,
        onOpenEmergency: _openEmergency,
        onNavigateTab: _onDestinationSelected,
      ),
    ];
  }

  void _onDestinationSelected(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
  }

  void _openChecklist() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Pre-Visit Checklist')),
          body: const ChecklistScreen(),
        ),
      ),
    );
  }

  void _openEmergency() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Emergency Help')),
          body: const EmergencyScreen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          layoutBuilder: (currentChild, previousChildren) => Stack(
            alignment: Alignment.centerLeft,
            children: [
              ...previousChildren,
              ?currentChild,
            ],
          ),
          child: Row(
            key: ValueKey<int>(_selectedIndex),
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_selectedIndex == 0) ...[
                Icon(
                  Icons.shield_rounded,
                  color: colorScheme.primary,
                  size: 24,
                ),
                const SizedBox(width: 8),
              ],
              Text(_titles[_selectedIndex]),
            ],
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Search',
            icon: const Icon(Icons.search_rounded),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => GlobalSearchScreen(
                  onNavigateTab: _onDestinationSelected,
                ),
              ),
            ),
          ),
        ],
      ),
      // Preserves every tab's State (scroll position, search, quiz progress)
      // while applying smooth fade + subtle slide transitions on switch.
      body: Stack(
        fit: StackFit.expand,
        children: List.generate(_screens.length, (index) {
          final isActive = index == _selectedIndex;
          return IgnorePointer(
            ignoring: !isActive,
            child: TickerMode(
              enabled: isActive,
              child: AnimatedOpacity(
                opacity: isActive ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: AnimatedSlide(
                  offset: isActive ? Offset.zero : const Offset(0, 0.025),
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  child: _screens[index],
                ),
              ),
            ),
          );
        }),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onDestinationSelected,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        animationDuration: const Duration(milliseconds: 300),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz_rounded),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Bookmarks',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
