import 'package:material_ui/material_ui.dart';
import '../../core/state/settings_controller.dart';
import 'emergency_screen.dart';
import 'first_aid_catalog_screen.dart';
import 'home_dashboard_screen.dart';
import 'settings_screen.dart';

/// Root 4-tab Material 3 navigation shell for FirstSpark.
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.settingsController,
    this.initialIndex = 0,
  });

  final SettingsController settingsController;
  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, 3);
  }

  void _selectTab(int index) {
    if (_currentIndex == index) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeDashboardScreen(
        settingsController: widget.settingsController,
        onSelectTab: _selectTab,
      ),
      FirstAidCatalogScreen(
        settingsController: widget.settingsController,
      ),
      const EmergencyScreen(),
      SettingsScreen(
        settingsController: widget.settingsController,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.medical_services_outlined),
            selectedIcon: Icon(Icons.medical_services_rounded),
            label: 'First Aid',
          ),
          NavigationDestination(
            icon: Icon(Icons.emergency_outlined),
            selectedIcon: Icon(Icons.emergency_rounded),
            label: 'Emergency',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
