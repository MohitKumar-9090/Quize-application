import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../core/widgets/charts.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/progress_ring.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/shimmer_box.dart';
import '../../core/widgets/stat_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppState.dashboardController;
    final profile = controller.profile;
    final scheme = Theme.of(context).colorScheme;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width > 1024;

    Widget welcomeHeader = GlassCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: scheme.primary,
            child: Text(
              profile.avatarInitials,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome, ${profile.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
                Text(
                  '${profile.department} - ${profile.college}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    Widget statTilesGrid = LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 520 ? 4 : 2;
        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.35,
          children: [
            StatTile(icon: Icons.bolt, label: 'XP Points', value: '${profile.xp}', color: scheme.primary),
            StatTile(icon: Icons.leaderboard, label: 'Current Rank', value: '#${profile.rank}', color: scheme.secondary),
            StatTile(icon: Icons.local_fire_department, label: 'Streak', value: '${profile.streak} days', color: scheme.tertiary),
            StatTile(icon: Icons.workspace_premium, label: 'Level', value: profile.level, color: scheme.error),
          ],
        );
      },
    );

    Widget dailyChallenge = GlassCard(
      child: Row(
        children: [
          ProgressRing(
            progress: 0.72,
            center: Text(
              '72%',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Challenge',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                const Text('Complete 6 Java OOP questions to unlock 250 XP and protect your streak.'),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.quizCategories),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start challenge'),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    Widget categoriesSection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: 'Quiz Categories',
          actionLabel: 'View all',
          onAction: () => Navigator.pushNamed(context, AppRoutes.quizCategories),
        ),
        const SizedBox(height: 8),
        ...controller.categories.map((category) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.quizCategories),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: category.color.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(category.icon, color: category.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(category.title, style: const TextStyle(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 4),
                        Text(
                          category.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Text('${category.totalQuestions} Q'),
                ],
              ),
            ),
          );
        }),
      ],
    );

    Widget performanceSection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'Recent Performance'),
        const SizedBox(height: 8),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerBox(child: MiniLineChart(values: controller.weeklyProgress)),
              const SizedBox(height: 10),
              Text(
                'Accuracy is trending upward this week.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );

    Widget achievementsSection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'Achievement Badges'),
        const SizedBox(height: 8),
        SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final achievement = controller.achievements[index];
              return SizedBox(
                width: 154,
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        achievement.unlocked ? Icons.verified : Icons.lock,
                        color: achievement.unlocked ? scheme.secondary : scheme.outline,
                      ),
                      const Spacer(),
                      Text(
                        achievement.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      LinearProgressIndicator(value: achievement.progress),
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemCount: controller.achievements.length,
          ),
        ),
      ],
    );

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                welcomeHeader,
                const SizedBox(height: 20),
                statTilesGrid,
                const SizedBox(height: 20),
                dailyChallenge,
                const SizedBox(height: 20),
                performanceSection,
              ],
            ),
          ),
          VerticalDivider(width: 1, color: scheme.outlineVariant),
          Expanded(
            flex: 2,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                categoriesSection,
                const SizedBox(height: 24),
                achievementsSection,
              ],
            ),
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        welcomeHeader,
        const SizedBox(height: 16),
        statTilesGrid,
        const SizedBox(height: 18),
        dailyChallenge,
        const SizedBox(height: 20),
        categoriesSection,
        const SizedBox(height: 10),
        performanceSection,
        const SizedBox(height: 18),
        achievementsSection,
      ],
    );
  }
}
