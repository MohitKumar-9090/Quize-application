import 'package:flutter/material.dart';

import '../../app/app_state.dart';
import '../../controllers/leaderboard_controller.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/section_header.dart';
import '../../models/leaderboard_entry.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  var _period = LeaderboardPeriod.weekly;

  Widget _buildPodium(List<LeaderboardEntry> topThree, ColorScheme scheme) {
    if (topThree.length < 3) return const SizedBox.shrink();

    final rank1 = topThree[0];
    final rank2 = topThree[1];
    final rank3 = topThree[2];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Rank 2
        Expanded(
          child: _buildPodiumCard(rank2, 2, 130, scheme.secondaryContainer, scheme),
        ),
        const SizedBox(width: 12),
        // Rank 1
        Expanded(
          child: _buildPodiumCard(rank1, 1, 165, scheme.tertiaryContainer, scheme),
        ),
        const SizedBox(width: 12),
        // Rank 3
        Expanded(
          child: _buildPodiumCard(rank3, 3, 110, scheme.secondaryContainer.withOpacity(0.7), scheme),
        ),
      ],
    );
  }

  Widget _buildPodiumCard(LeaderboardEntry entry, int rank, double height, Color containerColor, ColorScheme scheme) {
    return GlassCard(
      child: SizedBox(
        height: height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: containerColor,
              radius: 18,
              child: Text(
                '#$rank',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: scheme.onSurface,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              entry.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            Text(
              entry.college,
              style: const TextStyle(fontSize: 10),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              '${entry.xp} XP',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: scheme.primary,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardTile(LeaderboardEntry entry, ColorScheme scheme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: entry.rank <= 3 ? scheme.tertiaryContainer : scheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '#${entry.rank}',
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.name, style: const TextStyle(fontWeight: FontWeight.w900)),
                  Text(
                    '${entry.college} - ${entry.title}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${entry.xp} XP', style: const TextStyle(fontWeight: FontWeight.w900)),
                Text('${entry.accuracy.toStringAsFixed(0)}% acc'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final entries = AppState.leaderboardController.entriesFor(_period);
    final scheme = Theme.of(context).colorScheme;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width > 1024;

    if (isDesktop) {
      final topThree = entries.take(3).toList();
      final remaining = entries.skip(3).toList();

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                SegmentedButton<LeaderboardPeriod>(
                  segments: const [
                    ButtonSegment(value: LeaderboardPeriod.daily, label: Text('Daily')),
                    ButtonSegment(value: LeaderboardPeriod.weekly, label: Text('Weekly')),
                    ButtonSegment(value: LeaderboardPeriod.monthly, label: Text('Monthly')),
                    ButtonSegment(value: LeaderboardPeriod.category, label: Text('Category')),
                  ],
                  selected: {_period},
                  onSelectionChanged: (value) => setState(() => _period = value.first),
                ),
                const SizedBox(height: 28),
                SectionHeader(title: 'Top Performers'),
                const SizedBox(height: 12),
                _buildPodium(topThree, scheme),
              ],
            ),
          ),
          VerticalDivider(width: 1, color: scheme.outlineVariant),
          Expanded(
            flex: 2,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                SectionHeader(title: 'Leaderboard Ranks'),
                const SizedBox(height: 8),
                ...remaining.map((entry) => _buildLeaderboardTile(entry, scheme)),
              ],
            ),
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SegmentedButton<LeaderboardPeriod>(
          segments: const [
            ButtonSegment(value: LeaderboardPeriod.daily, label: Text('Daily')),
            ButtonSegment(value: LeaderboardPeriod.weekly, label: Text('Weekly')),
            ButtonSegment(value: LeaderboardPeriod.monthly, label: Text('Monthly')),
            ButtonSegment(value: LeaderboardPeriod.category, label: Text('Category')),
          ],
          selected: {_period},
          onSelectionChanged: (value) => setState(() => _period = value.first),
        ),
        const SizedBox(height: 16),
        ...entries.map((entry) => _buildLeaderboardTile(entry, scheme)),
      ],
    );
  }
}
