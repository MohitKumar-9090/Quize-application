import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../core/widgets/charts.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/progress_ring.dart';
import '../../core/widgets/section_header.dart';
import '../../models/performance_report.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.report});

  final PerformanceReport report;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Result Report')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GlassCard(
            child: Row(
              children: [
                ProgressRing(
                  progress: report.accuracy / 100,
                  center: Text(
                    '${report.accuracy.toStringAsFixed(0)}%',
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        report.quizTitle,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 6),
                      Text('Score: ${report.score} XP'),
                      Text('Correct: ${report.correctAnswers}/${report.totalQuestions}'),
                      Text('Skipped: ${report.skippedQuestions}'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SectionHeader(title: 'Topic Wise Report'),
          const SizedBox(height: 8),
          GlassCard(child: TopicBarChart(values: report.topicAccuracy)),
          const SizedBox(height: 18),
          SectionHeader(title: 'Strengths and Improvements'),
          const SizedBox(height: 8),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TagRow(title: 'Strong Topics', values: report.strongTopics, color: scheme.secondary),
                const SizedBox(height: 12),
                _TagRow(title: 'Weak Topics', values: report.weakTopics, color: scheme.error),
                const SizedBox(height: 12),
                ...report.suggestions.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.auto_awesome, size: 20, color: scheme.primary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(item)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.quizCategories),
            icon: const Icon(Icons.replay),
            label: const Text('Retake quiz'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false),
            icon: const Icon(Icons.dashboard),
            label: const Text('Back to dashboard'),
          ),
        ],
      ),
    );
  }
}

class _TagRow extends StatelessWidget {
  const _TagRow({
    required this.title,
    required this.values,
    required this.color,
  });

  final String title;
  final List<String> values;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: (values.isEmpty ? ['Needs more attempts'] : values).map((value) {
            return Chip(
              label: Text(value),
              backgroundColor: color.withOpacity(0.14),
            );
          }).toList(),
        ),
      ],
    );
  }
}
