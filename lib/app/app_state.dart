import '../controllers/auth_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/leaderboard_controller.dart';
import '../core/theme/theme_controller.dart';
import '../data/repositories/quiz_repository.dart';
import '../data/repositories/user_repository.dart';

class AppState {
  AppState._();

  static final quizRepository = QuizRepository();
  static final userRepository = UserRepository();
  static final themeController = ThemeController();
  static final authController = AuthController(userRepository);
  static final dashboardController = DashboardController(
    userRepository,
    quizRepository,
  );
  static final leaderboardController = LeaderboardController();
}
