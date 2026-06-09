import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../controllers/ai_recommendation_controller.dart';
import '../../controllers/quiz_controller.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/progress_ring.dart';
import '../../core/widgets/quiz_option_card.dart';
import '../../models/difficulty.dart';
import '../../models/question.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.args});

  final QuizLaunchArgs args;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final QuizController _controller;
  final _ai = AIRecommendationController();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = QuizController(AppState.quizRepository)
      ..startQuiz(categoryId: widget.args.categoryId, difficulty: widget.args.difficulty);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _controller.tick();
      if (_controller.secondsRemaining == 0) {
        _advanceOrFinish();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _advanceOrFinish() async {
    if (!_controller.nextQuestion()) {
      _timer?.cancel();
      final report = _controller.finish();
      final profile = AppState.userRepository.getProfile();
      await AppState.userRepository.addQuizResult(profile.email, report);
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.results, arguments: report);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final session = _controller.session;
        if (session == null || session.questions.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Quiz')),
            body: const Center(child: Text('No questions available for this selection.')),
          );
        }
        final question = session.currentQuestion;
        final bookmarked = session.bookmarked.contains(question.id);
        final feedback = _ai.feedbackFor(question);
        return Scaffold(
          appBar: AppBar(
            title: Text(session.title),
            actions: [
              IconButton(
                tooltip: 'Bookmark',
                onPressed: _controller.toggleBookmark,
                icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      minHeight: 10,
                      value: session.progress,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(width: 14),
                  ProgressRing(
                    size: 64,
                    strokeWidth: 7,
                    progress: _controller.secondsRemaining / 30,
                    center: Text(
                      '${_controller.secondsRemaining}',
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Chip(label: Text(question.type.label)),
                        const SizedBox(width: 8),
                        Chip(label: Text(question.difficulty.label)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Question ${session.currentIndex + 1} of ${session.questions.length}',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      question.text,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    if (question.imageDescription != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Theme.of(context).colorScheme.primaryContainer,
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.image),
                            const SizedBox(width: 12),
                            Expanded(child: Text(question.imageDescription!)),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ...question.options.map(
                (option) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: QuizOptionCard(
                    option: option,
                    selected: _controller.selectedAnswer == option,
                    onTap: () => _controller.selectAnswer(option),
                  ),
                ),
              ),
              if (_controller.selectedAnswer != null && !question.isCorrect(_controller.selectedAnswer)) ...[
                const SizedBox(height: 4),
                GlassCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.tips_and_updates, color: Theme.of(context).colorScheme.tertiary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('AI Learning Tip', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 6),
                            Text(feedback.explanation),
                            const SizedBox(height: 4),
                            Text('Suggested topic: ${feedback.suggestedTopic}'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _controller.skipQuestion,
                      icon: const Icon(Icons.skip_next),
                      label: const Text('Skip'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _controller.markReviewLater,
                      icon: const Icon(Icons.rate_review),
                      label: const Text('Review'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: _advanceOrFinish,
                icon: Icon(session.isLastQuestion ? Icons.flag : Icons.arrow_forward),
                label: Text(session.isLastQuestion ? 'Finish quiz' : 'Next question'),
              ),
            ],
          ),
        );
      },
    );
  }
}
