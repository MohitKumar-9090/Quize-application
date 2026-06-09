class PerformanceReport {
  const PerformanceReport({
    required this.id,
    required this.quizTitle,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.skippedQuestions,
    required this.timeSpent,
    required this.completedAt,
    required this.topicAccuracy,
    required this.strongTopics,
    required this.weakTopics,
    required this.suggestions,
  });

  final String id;
  final String quizTitle;
  final int totalQuestions;
  final int correctAnswers;
  final int skippedQuestions;
  final Duration timeSpent;
  final DateTime completedAt;
  final Map<String, double> topicAccuracy;
  final List<String> strongTopics;
  final List<String> weakTopics;
  final List<String> suggestions;

  double get accuracy {
    if (totalQuestions == 0) return 0;
    return correctAnswers / totalQuestions * 100;
  }

  int get score => correctAnswers * 10;
}
