import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';
import 'package:jatra_flow/core/theme/app_text_styles.dart';
import 'package:jatra_flow/pages/visitor/map/visitor_map.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  static const _tabs = [
    BottomNavigationBarItem(
      icon: Icon(Icons.map_outlined),
      activeIcon: Icon(Icons.map),
      label: 'Map',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.directions_outlined),
      activeIcon: Icon(Icons.directions),
      label: 'Route',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.notifications_outlined),
      activeIcon: Icon(Icons.notifications),
      label: 'Alerts',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.settings_outlined),
      activeIcon: Icon(Icons.settings),
      label: 'Settings',
    ),
  ];

  final List<Widget> _pages = [
    const VisitorMap(),
    Image.asset(
      'assets/images/onboarding/onboarding_2.png',
      semanticLabel: 'Sample route',
    ),
    Image.asset(
      'assets/images/onboarding/onboarding_3.png',
      semanticLabel: 'Sample alerts',
    ),
    Text('No preferences set yet.', style: AppTextStyles.body),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(toolbarHeight: 0, automaticallyImplyLeading: false)
          : AppBar(
              title: Text(_tabs[_selectedIndex].label!),
              automaticallyImplyLeading: false,
            ),
      body: SafeArea(
        bottom: false,
        child: _selectedIndex == 0
            ? _pages[0]
            : Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimens.pagePadding),
                  child: _pages[_selectedIndex],
                ),
              ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: _tabs,
        backgroundColor: colors.surface,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.onSurfaceVariant,
        selectedFontSize: 12,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
