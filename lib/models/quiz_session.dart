import 'question.dart';

class QuizSession {
  QuizSession({
    required this.id,
    required this.title,
    required this.questions,
    required this.startedAt,
    this.currentIndex = 0,
    Map<String, String>? answers,
    Set<String>? skipped,
    Set<String>? bookmarked,
    Set<String>? reviewLater,
  })  : answers = answers ?? {},
        skipped = skipped ?? {},
        bookmarked = bookmarked ?? {},
        reviewLater = reviewLater ?? {};

  final String id;
  final String title;
  final List<Question> questions;
  final DateTime startedAt;
  int currentIndex;
  final Map<String, String> answers;
  final Set<String> skipped;
  final Set<String> bookmarked;
  final Set<String> reviewLater;

  Question get currentQuestion => questions[currentIndex];
  bool get isLastQuestion => currentIndex >= questions.length - 1;
  double get progress => questions.isEmpty ? 0 : (currentIndex + 1) / questions.length;
}
