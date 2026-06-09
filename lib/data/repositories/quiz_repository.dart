import 'dart:math';

import '../../models/difficulty.dart';
import '../../models/question.dart';
import '../../models/quiz_category.dart';
import '../mock/mock_data.dart';

class QuizRepository {
  List<QuizCategory> getCategories() => List.unmodifiable(MockData.categories);

  QuizCategory categoryById(String id) {
    return MockData.categories.firstWhere(
      (category) => category.id == id,
      orElse: () => MockData.categories.first,
    );
  }

  List<Question> getQuestions({
    required String categoryId,
    required Difficulty difficulty,
    int limit = 6,
  }) {
    final filtered = MockData.questions
        .where((question) => question.categoryId == categoryId && question.difficulty == difficulty)
        .toList();
    final fallback = MockData.questions.where((question) => question.categoryId == categoryId).toList();
    final selected = filtered.isEmpty ? fallback : filtered;
    selected.shuffle(Random());
    return selected.take(limit).map(_shuffleOptions).toList();
  }

  List<Question> search(String keyword) {
    final normalized = keyword.toLowerCase();
    return MockData.questions.where((question) {
      return question.text.toLowerCase().contains(normalized) ||
          question.topic.toLowerCase().contains(normalized);
    }).toList();
  }

  Question _shuffleOptions(Question question) {
    final options = [...question.options]..shuffle(Random());
    return question.copyWith(options: options);
  }
}
