import '../data/repositories/quiz_repository.dart';
import '../data/repositories/user_repository.dart';
import '../models/achievement.dart';
import '../models/performance_report.dart';
import '../models/quiz_category.dart';
import '../models/user_profile.dart';

class DashboardController {
  DashboardController(this._userRepository, this._quizRepository);

  final UserRepository _userRepository;
  final QuizRepository _quizRepository;

  UserProfile get profile => _userRepository.getProfile();
  List<QuizCategory> get categories => _quizRepository.getCategories();
  List<Achievement> get achievements => _userRepository.getAchievements();
  List<PerformanceReport> get reports => _userRepository.getReports();

  List<double> get weeklyProgress => const [62, 70, 66, 78, 84, 81, 90];
}
