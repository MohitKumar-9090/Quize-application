import 'package:flutter/material.dart';

import '../../app/app_state.dart';
import '../../controllers/analytics_controller.dart';
import '../../core/widgets/charts.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/section_header.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AnalyticsController(AppState.userRepository);
    final report = controller.latestReport;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width > 1024;
    final scheme = Theme.of(context).colorScheme;

    Widget intelligenceCard = GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Performance Intelligence',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          const Text('Your analytics combine score, accuracy, topic strength, and time spent.'),
          const SizedBox(height: 16),
          MiniLineChart(values: controller.improvementGraph),
        ],
      ),
    );

    Widget latestQuizCard = GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(report.quizTitle, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text('Accuracy: ${report.accuracy.toStringAsFixed(1)}%'),
          Text('Time Spent: ${report.timeSpent.inMinutes} min ${report.timeSpent.inSeconds % 60} sec'),
          const SizedBox(height: 14),
          TopicBarChart(values: report.topicAccuracy),
        ],
      ),
    );

    Widget recommendationsSection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'AI Study Recommendations'),
        const SizedBox(height: 8),
        ...report.suggestions.map(
          (suggestion) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GlassCard(
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(child: Text(suggestion)),
                ],
              ),
            ),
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
                intelligenceCard,
                const SizedBox(height: 24),
                recommendationsSection,
              ],
            ),
          ),
          VerticalDivider(width: 1, color: scheme.outlineVariant),
          Expanded(
            flex: 2,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                SectionHeader(title: 'Latest Quiz'),
                const SizedBox(height: 8),
                latestQuizCard,
              ],
            ),
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        intelligenceCard,
        const SizedBox(height: 18),
        SectionHeader(title: 'Latest Quiz'),
        const SizedBox(height: 8),
        latestQuizCard,
        const SizedBox(height: 18),
        recommendationsSection,
      ],
    );
  }
}
