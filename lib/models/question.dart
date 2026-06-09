import 'difficulty.dart';

enum QuestionType { mcq, trueFalse, fillBlank, matchFollowing, imageBased }

extension QuestionTypeLabel on QuestionType {
  String get label {
    switch (this) {
      case QuestionType.mcq:
        return 'MCQ';
      case QuestionType.trueFalse:
        return 'True/False';
      case QuestionType.fillBlank:
        return 'Fill Blank';
      case QuestionType.matchFollowing:
        return 'Match';
      case QuestionType.imageBased:
        return 'Image';
    }
  }
}

class Question {
  const Question({
    required this.id,
    required this.categoryId,
    required this.topic,
    required this.text,
    required this.type,
    required this.difficulty,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    required this.learningTip,
    this.imageDescription,
    this.matchPairs = const {},
    this.points = 10,
  });

  final String id;
  final String categoryId;
  final String topic;
  final String text;
  final QuestionType type;
  final Difficulty difficulty;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
  final String learningTip;
  final String? imageDescription;
  final Map<String, String> matchPairs;
  final int points;

  bool isCorrect(String? answer) {
    return answer != null && answer.trim().toLowerCase() == correctAnswer.trim().toLowerCase();
  }

  Question copyWith({List<String>? options}) {
    return Question(
      id: id,
      categoryId: categoryId,
      topic: topic,
      text: text,
      type: type,
      difficulty: difficulty,
      options: options ?? this.options,
      correctAnswer: correctAnswer,
      explanation: explanation,
      learningTip: learningTip,
      imageDescription: imageDescription,
      matchPairs: matchPairs,
      points: points,
    );
  }
}
