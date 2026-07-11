import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../features/notes/screens/home_screen.dart';
import '../features/ai/screens/ai_assistant_screen.dart';
import '../features/settings/screens/settings_screen.dart';
import '../features/sync/screens/sync_screen.dart';
import '../features/plugins/screens/plugins_screen.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    const HomeScreen(),
    const AIAssistantScreen(),
    const SyncScreen(),
    const PluginsScreen(),
    const SettingsScreen(),
  ];
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.note_outlined),
            selectedIcon: const Icon(Icons.note),
            label: l10n?.notes ?? 'Notes',
          ),
          NavigationDestination(
            icon: const Icon(Icons.auto_awesome_outlined),
            selectedIcon: const Icon(Icons.auto_awesome),
            label: l10n?.ai ?? 'AI',
          ),
          NavigationDestination(
            icon: const Icon(Icons.cloud_sync_outlined),
            selectedIcon: const Icon(Icons.cloud_sync),
            label: l10n?.sync ?? 'Sync',
          ),
          NavigationDestination(
            icon: const Icon(Icons.extension_outlined),
            selectedIcon: const Icon(Icons.extension),
            label: l10n?.plugins ?? 'Plugins',
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: l10n?.settings ?? 'Settings',
          ),
        ],
      ),
    );
  }
}
