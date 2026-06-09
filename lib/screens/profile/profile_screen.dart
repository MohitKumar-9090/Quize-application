import 'package:flutter/material.dart';

import '../../app/app_state.dart';
import '../../core/utils/result_exporter.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/section_header.dart';
import '../../data/services/notification_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _notifications = NotificationService();
  final _exporter = ResultExporter();
  bool _loading = false;

  void _showEditNameDialog(String currentName, String email) {
    if (AppState.authController.isGuestMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile editing is not available in Guest Mode.')),
      );
      return;
    }

    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit Name'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final newName = controller.text.trim();
                if (newName.isEmpty) return;
                Navigator.pop(dialogContext);

                setState(() => _loading = true);
                final success = await AppState.userRepository.updateName(email, newName);
                setState(() => _loading = false);

                if (!mounted) return;
                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Name updated successfully.')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Failed to update name.')),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showChangePasswordDialog(String email) {
    if (AppState.authController.isGuestMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password changes are not available in Guest Mode.')),
      );
      return;
    }

    final currentPass = TextEditingController();
    final newPass = TextEditingController();
    final confirmPass = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Change Password'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: currentPass,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Current Password'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: newPass,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'New Password'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: confirmPass,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Confirm New Password'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final curr = currentPass.text;
                final np = newPass.text;
                final cp = confirmPass.text;

                if (curr.isEmpty || np.isEmpty || cp.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill all fields.')),
                  );
                  return;
                }

                if (np.length < 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('New password must be at least 6 characters.')),
                  );
                  return;
                }

                if (np != cp) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('New passwords do not match.')),
                  );
                  return;
                }

                Navigator.pop(dialogContext);
                setState(() => _loading = true);
                final success = await AppState.userRepository.changePassword(email, curr, np);
                setState(() => _loading = false);

                if (!mounted) return;
                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Password changed successfully.')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Failed to change password. Verify your current password.')),
                  );
                }
              },
              child: const Text('Change'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = AppState.userRepository.getProfile();
    final reportsList = AppState.userRepository.getReports();
    final report = reportsList.isNotEmpty ? reportsList.first : null;
    final scheme = Theme.of(context).colorScheme;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width > 1024;
    final isGuest = AppState.authController.isGuestMode;

    Widget profileCard = GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: scheme.primary,
                child: Text(
                  profile.avatarInitials,
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profile.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                    Text(profile.email),
                    Text('${profile.department} - ${profile.college}'),
                  ],
                ),
              ),
            ],
          ),
          if (!isGuest) ...[
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _showEditNameDialog(profile.name, profile.email),
                  icon: const Icon(Icons.edit, size: 18),
                  label: const Text('Edit Name'),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () => _showChangePasswordDialog(profile.email),
                  icon: const Icon(Icons.lock_reset, size: 18),
                  label: const Text('Change Password'),
                ),
              ],
            ),
          ],
        ],
      ),
    );

    Widget historySection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'Quiz History'),
        const SizedBox(height: 8),
        if (profile.quizHistory.isEmpty)
          const GlassCard(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text('No quiz history yet. Take your first quiz!'),
              ),
            ),
          )
        else
          ...profile.quizHistory.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                child: Row(
                  children: [
                    Icon(Icons.assignment_turned_in, color: scheme.secondary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title, style: const TextStyle(fontWeight: FontWeight.w900)),
                          Text('${item.accuracy.toStringAsFixed(0)}% accuracy'),
                        ],
                      ),
                    ),
                    Text('${item.score} XP'),
                  ],
                ),
              ),
            ),
          ),
      ],
    );

    Widget featuresSection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'Advanced Features'),
        const SizedBox(height: 8),
        GlassCard(
          child: Column(
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _notifications.enabled,
                onChanged: (_) => setState(() {
                  _notifications.toggle();
                }),
                title: const Text('Notifications'),
                subtitle: Text(_notifications.nextReminderMessage(profile.streak)),
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.picture_as_pdf),
                title: const Text('PDF Result Export'),
                onTap: () {
                  if (report == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No performance reports available to export.')),
                    );
                    return;
                  }
                  final text = _exporter.createPdfSummary(report);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text.split('\n').first)));
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.card_membership),
                title: const Text('Certificate Generation'),
                onTap: () {
                  if (report == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No performance reports available for certificate.')),
                    );
                    return;
                  }
                  final text = _exporter.createCertificateText(profile.name, report);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
                },
              ),
            ],
          ),
        ),
      ],
    );

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                profileCard,
                if (_loading) ...[
                  const SizedBox(height: 20),
                  const Center(child: CircularProgressIndicator()),
                ],
              ],
            ),
          ),
          VerticalDivider(width: 1, color: scheme.outlineVariant),
          Expanded(
            flex: 3,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                historySection,
                const SizedBox(height: 24),
                featuresSection,
              ],
            ),
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        profileCard,
        if (_loading) ...[
          const SizedBox(height: 12),
          const Center(child: CircularProgressIndicator()),
        ],
        const SizedBox(height: 18),
        historySection,
        const SizedBox(height: 18),
        featuresSection,
      ],
    );
  }
}
