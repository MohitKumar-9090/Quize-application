import '../data/mock/mock_data.dart';
import '../models/question.dart';
import '../models/quiz_category.dart';

class AdminController {
  final List<Question> _questions = [...MockData.questions];

  List<Question> get questions => List.unmodifiable(_questions);
  List<QuizCategory> get categories => List.unmodifiable(MockData.categories);

  void addQuestion(Question question) {
    _questions.add(question);
  }

  void deleteQuestion(String id) {
    _questions.removeWhere((question) => question.id == id);
  }

  int questionsInCategory(String categoryId) {
    return _questions.where((question) => question.categoryId == categoryId).length;
  }

  String exportResultsCsv() {
    return 'student,quiz,score,accuracy\nAarav Sharma,Java OOP Essentials,86,86';
  }
}
