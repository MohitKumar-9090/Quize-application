import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/section_header.dart';
import '../../models/difficulty.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  Difficulty _difficulty = Difficulty.medium;
  var _query = '';
  var _offlineMode = true;

  @override
  Widget build(BuildContext context) {
    final repository = AppState.quizRepository;
    final categories = repository.getCategories();
    final searchResults = _query.trim().isEmpty ? const [] : repository.search(_query);
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Categories')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: const InputDecoration(
                    labelText: 'Search questions or topics',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: SegmentedButton<Difficulty>(
                        segments: Difficulty.values
                            .map((difficulty) => ButtonSegment(
                                  value: difficulty,
                                  label: Text(difficulty.label),
                                ))
                            .toList(),
                        selected: {_difficulty},
                        onSelectionChanged: (value) => setState(() => _difficulty = value.first),
                      ),
                    ),
                  ],
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _offlineMode,
                  onChanged: (value) => setState(() => _offlineMode = value),
                  title: const Text('Offline question cache'),
                  subtitle: Text(_offlineMode ? 'Using cached packs' : 'Online refresh enabled'),
                ),
              ],
            ),
          ),
          if (searchResults.isNotEmpty) ...[
            const SizedBox(height: 18),
            SectionHeader(title: 'Search Results'),
            const SizedBox(height: 8),
            ...searchResults.map(
              (question) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GlassCard(
                  child: Row(
                    children: [
                      Icon(Icons.quiz, color: scheme.primary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '${question.topic}: ${question.text}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),
          SectionHeader(title: 'Choose a Category'),
          const SizedBox(height: 8),
          ...categories.map(
            (category) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassCard(
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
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
                          Text(
                            category.title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                          ),
                          Text(
                            category.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Start quiz',
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.quiz,
                          arguments: QuizLaunchArgs(
                            categoryId: category.id,
                            difficulty: _difficulty,
                          ),
                        );
                      },
                      icon: const Icon(Icons.play_circle_fill),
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
