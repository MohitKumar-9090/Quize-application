import 'package:flutter/foundation.dart';

import '../data/repositories/quiz_repository.dart';
import '../models/difficulty.dart';
import '../models/performance_report.dart';
import '../models/question.dart';
import '../models/quiz_category.dart';
import '../models/quiz_session.dart';

class QuizController extends ChangeNotifier {
  QuizController(this._quizRepository);

  final QuizRepository _quizRepository;
  QuizSession? _session;
  String? _selectedAnswer;
  int _secondsRemaining = 30;

  QuizSession? get session => _session;
  String? get selectedAnswer => _selectedAnswer;
  int get secondsRemaining => _secondsRemaining;
  bool get hasSession => _session != null;

  void startQuiz({
    required String categoryId,
    required Difficulty difficulty,
  }) {
    final category = _quizRepository.categoryById(categoryId);
    final questions = _quizRepository.getQuestions(categoryId: categoryId, difficulty: difficulty);
    _session = QuizSession(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: '${category.title} ${difficulty.label}',
      questions: questions,
      startedAt: DateTime.now(),
    );
    _selectedAnswer = null;
    _secondsRemaining = 30;
    notifyListeners();
  }

  QuizCategory categoryById(String id) => _quizRepository.categoryById(id);

  void tick() {
    if (_secondsRemaining > 0) {
      _secondsRemaining--;
      notifyListeners();
    }
  }

  void selectAnswer(String answer) {
    _selectedAnswer = answer;
    final session = _session;
    if (session != null) {
      session.answers[session.currentQuestion.id] = answer;
    }
    notifyListeners();
  }

  void toggleBookmark() {
    final question = _session?.currentQuestion;
    if (question == null) return;
    final bookmarked = _session!.bookmarked;
    bookmarked.contains(question.id) ? bookmarked.remove(question.id) : bookmarked.add(question.id);
    notifyListeners();
  }

  void markReviewLater() {
    final question = _session?.currentQuestion;
    if (question == null) return;
    _session!.reviewLater.add(question.id);
    nextQuestion();
  }

  void skipQuestion() {
    final question = _session?.currentQuestion;
    if (question == null) return;
    _session!.skipped.add(question.id);
    nextQuestion();
  }

  bool nextQuestion() {
    final session = _session;
    if (session == null) return false;
    if (session.isLastQuestion) return false;
    session.currentIndex++;
    _selectedAnswer = session.answers[session.currentQuestion.id];
    _secondsRemaining = 30;
    notifyListeners();
    return true;
  }

  PerformanceReport finish() {
    final session = _session;
    if (session == null) {
      return PerformanceReport(
        id: 'empty',
        quizTitle: 'Quiz',
        totalQuestions: 0,
        correctAnswers: 0,
        skippedQuestions: 0,
        timeSpent: Duration.zero,
        completedAt: DateTime.fromMillisecondsSinceEpoch(0),
        topicAccuracy: {},
        strongTopics: [],
        weakTopics: [],
        suggestions: [],
      );
    }

    final topicTotals = <String, int>{};
    final topicCorrect = <String, int>{};
    var correct = 0;
    for (final question in session.questions) {
      topicTotals[question.topic] = (topicTotals[question.topic] ?? 0) + 1;
      if (question.isCorrect(session.answers[question.id])) {
        correct++;
        topicCorrect[question.topic] = (topicCorrect[question.topic] ?? 0) + 1;
      }
    }

    final topicAccuracy = <String, double>{};
    for (final topic in topicTotals.keys) {
      topicAccuracy[topic] = ((topicCorrect[topic] ?? 0) / topicTotals[topic]!) * 100;
    }

    final strongTopics = topicAccuracy.entries.where((entry) => entry.value >= 75).map((entry) => entry.key).toList();
    final weakTopics = topicAccuracy.entries.where((entry) => entry.value < 75).map((entry) => entry.key).toList();

    return PerformanceReport(
      id: session.id,
      quizTitle: session.title,
      totalQuestions: session.questions.length,
      correctAnswers: correct,
      skippedQuestions: session.skipped.length,
      timeSpent: DateTime.now().difference(session.startedAt),
      completedAt: DateTime.now(),
      topicAccuracy: topicAccuracy,
      strongTopics: strongTopics,
      weakTopics: weakTopics,
      suggestions: weakTopics
          .map((topic) => 'Review $topic with flashcards, then retry a hard question set.')
          .toList(),
    );
  }
}
