import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../core/constants/app_copy.dart';
import '../../core/widgets/smart_quiz_drawer.dart';
import '../analytics/analytics_screen.dart';
import '../leaderboard/leaderboard_screen.dart';
import '../profile/profile_screen.dart';
import '../profile/quiz_history_screen.dart';
import '../settings/settings_screen.dart';
import 'dashboard_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  var _index = 0;

  static const _titles = [
    'Dashboard',
    'Analytics',
    'Leaderboard',
    'Profile',
    'Quiz History',
    'Settings',
  ];
  static const _pages = [
    DashboardScreen(),
    AnalyticsScreen(),
    LeaderboardScreen(),
    ProfileScreen(),
    QuizHistoryScreen(),
    SettingsScreen(),
  ];

  int? get _drawerSelectedIndex {
    return switch (_index) {
      0 => 0,
      3 => 1,
      4 => 2,
      5 => 3,
      _ => null,
    };
  }

  int get _bottomSelectedIndex {
    return _index < 4 ? _index : 3;
  }

  void _selectDrawerDestination(int index) {
    Navigator.pop(context);
    setState(() {
      _index = switch (index) {
        0 => 0,
        1 => 3,
        2 => 4,
        3 => 5,
        _ => 0,
      };
    });
  }

  Future<void> _showLogoutDialog() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.logout),
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              onPressed: () => Navigator.pop(dialogContext, true),
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true) return;

    try {
      await AppState.authController.logout();
      if (!mounted) return;

      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout failed: $error')),
      );
    }
  }

  Widget _buildSidebar() {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 260,
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(
            color: scheme.outlineVariant,
            width: 1,
          ),
        ),
        color: Theme.of(context).cardColor,
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Sidebar Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.school, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppCopy.appName,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                        Text(
                          AppCopy.tagline,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 16),
            // Sidebar Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _buildSidebarTile(0, Icons.dashboard, 'Home'),
                  _buildSidebarTile(1, Icons.insights, 'Analytics'),
                  _buildSidebarTile(2, Icons.emoji_events, 'Leaderboard'),
                  _buildSidebarTile(3, Icons.person, 'Profile'),
                  _buildSidebarTile(4, Icons.history, 'Quiz History'),
                  _buildSidebarTile(5, Icons.settings, 'Settings'),
                ],
              ),
            ),
            const Divider(height: 1),
            // Logout Button at bottom
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListTile(
                leading: Icon(Icons.logout, color: scheme.error),
                title: Text(
                  'Logout',
                  style: TextStyle(color: scheme.error, fontWeight: FontWeight.bold),
                ),
                onTap: _showLogoutDialog,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebarTile(int index, IconData icon, String label) {
    final isSelected = _index == index;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? scheme.primary : scheme.onSurfaceVariant,
        ),
        title: Text(
          label,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? scheme.primary : scheme.onSurface,
          ),
        ),
        selected: isSelected,
        selectedTileColor: scheme.primaryContainer.withOpacity(0.4),
        onTap: () {
          setState(() {
            _index = index;
          });
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width > 1024;

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            _buildSidebar(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppBar(
                    title: Text(_titles[_index], style: const TextStyle(fontWeight: FontWeight.w900)),
                    automaticallyImplyLeading: false,
                    actions: [
                      IconButton(
                        tooltip: 'Admin panel',
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.admin),
                        icon: const Icon(Icons.admin_panel_settings),
                      ),
                      AnimatedBuilder(
                        animation: AppState.themeController,
                        builder: (context, _) {
                          return IconButton(
                            tooltip: 'Theme',
                            onPressed: AppState.themeController.toggleTheme,
                            icon: Icon(AppState.themeController.isDark ? Icons.light_mode : Icons.dark_mode),
                          );
                        },
                      ),
                    ],
                  ),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minWidth: 1024,
                          maxWidth: 1400,
                        ),
                        child: _pages[_index],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      drawer: SmartQuizDrawer(
        selectedIndex: _drawerSelectedIndex,
        onDestinationSelected: _selectDrawerDestination,
        onLogout: () {
          Navigator.pop(context);
          _showLogoutDialog();
        },
      ),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppCopy.appName),
            Text(
              _titles[_index],
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Admin panel',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.admin),
            icon: const Icon(Icons.admin_panel_settings),
          ),
          AnimatedBuilder(
            animation: AppState.themeController,
            builder: (context, _) {
              return IconButton(
                tooltip: 'Theme',
                onPressed: AppState.themeController.toggleTheme,
                icon: Icon(AppState.themeController.isDark ? Icons.light_mode : Icons.dark_mode),
              );
            },
          ),
          IconButton(
            tooltip: 'Logout',
            onPressed: _showLogoutDialog,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _bottomSelectedIndex,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.insights), label: 'Analytics'),
          NavigationDestination(icon: Icon(Icons.emoji_events), label: 'Ranks'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
