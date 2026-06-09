import 'package:flutter/material.dart';

import '../../controllers/admin_controller.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/section_header.dart';
import '../../models/difficulty.dart';
import '../../models/question.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  final _controller = AdminController();
  var _query = '';

  @override
  Widget build(BuildContext context) {
    final questions = _controller.questions
        .where((question) =>
            question.text.toLowerCase().contains(_query.toLowerCase()) ||
            question.topic.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Panel')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 520 ? 3 : 1;
              return GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: columns == 1 ? 3.4 : 1.5,
                children: [
                  _AdminMetric(label: 'Questions', value: '${_controller.questions.length}', icon: Icons.quiz),
                  _AdminMetric(label: 'Categories', value: '${_controller.categories.length}', icon: Icons.category),
                  const _AdminMetric(label: 'Exports', value: 'CSV/PDF', icon: Icons.download),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          GlassCard(
            child: Column(
              children: [
                TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: const InputDecoration(
                    labelText: 'Search admin question bank',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          setState(() {
                            _controller.addQuestion(
                              Question(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                categoryId: 'java',
                                topic: 'Interfaces',
                                text: 'Which keyword declares an interface in Java?',
                                type: QuestionType.mcq,
                                difficulty: Difficulty.easy,
                                options: const ['interface', 'class', 'record', 'package'],
                                correctAnswer: 'interface',
                                explanation: 'The interface keyword declares a Java interface.',
                                learningTip: 'Interfaces define behavior contracts.',
                              ),
                            );
                          });
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('Add'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          final csv = _controller.exportResultsCsv();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(csv.split('\n').first)),
                          );
                        },
                        icon: const Icon(Icons.download),
                        label: const Text('Export'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SectionHeader(title: 'Manage Questions'),
          const SizedBox(height: 8),
          ...questions.map(
            (question) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                child: Row(
                  children: [
                    Icon(Icons.drag_indicator, color: scheme.outline),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(question.text, maxLines: 2, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 4),
                          Text(
                            '${question.topic} - ${question.difficulty.label} - ${question.type.label}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Edit question',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Edit workflow opened')),
                        );
                      },
                      icon: const Icon(Icons.edit),
                    ),
                    IconButton(
                      tooltip: 'Delete question',
                      onPressed: () => setState(() => _controller.deleteQuestion(question.id)),
                      icon: const Icon(Icons.delete),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminMetric extends StatelessWidget {
  const _AdminMetric({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GlassCard(
      child: Row(
        children: [
          Icon(icon, color: scheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                Text(label),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
