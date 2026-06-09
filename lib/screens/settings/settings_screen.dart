import 'package:flutter/material.dart';

import '../../app/app_state.dart';
import '../../core/constants/app_copy.dart';
import '../../core/widgets/glass_card.dart';
import '../../data/services/notification_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _notifications = NotificationService();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppCopy.appName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 4),
              Text(AppCopy.tagline),
              const SizedBox(height: 4),
              Text(AppCopy.builder),
            ],
          ),
        ),
        const SizedBox(height: 14),
        GlassCard(
          child: Column(
            children: [
              AnimatedBuilder(
                animation: AppState.themeController,
                builder: (context, _) {
                  return SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: AppState.themeController.isDark,
                    onChanged: (_) => AppState.themeController.toggleTheme(),
                    title: const Text('Dark Mode'),
                    subtitle: const Text('Switch between light and dark Material 3 themes.'),
                    secondary: const Icon(Icons.dark_mode),
                  );
                },
              ),
              const Divider(),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _notifications.enabled,
                onChanged: (_) => setState(() {
                  _notifications.toggle();
                }),
                title: const Text('Notifications'),
                subtitle: const Text('Daily quiz reminders and streak alerts.'),
                secondary: const Icon(Icons.notifications),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
