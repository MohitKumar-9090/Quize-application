import '../models/question.dart';

class AIFeedback {
  const AIFeedback({
    required this.explanation,
    required this.learningTip,
    required this.suggestedTopic,
  });

  final String explanation;
  final String learningTip;
  final String suggestedTopic;
}

class AIRecommendationController {
  AIFeedback feedbackFor(Question question) {
    return AIFeedback(
      explanation: question.explanation,
      learningTip: question.learningTip,
      suggestedTopic: question.topic,
    );
  }

  List<String> studyPlanFor(List<String> weakTopics) {
    return weakTopics
        .map((topic) => 'Practice 10 adaptive questions on $topic and review one concept note.')
        .toList();
  }
}
