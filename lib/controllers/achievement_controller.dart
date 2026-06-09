import '../data/repositories/user_repository.dart';
import '../models/achievement.dart';

class AchievementController {
  AchievementController(this._userRepository);

  final UserRepository _userRepository;

  List<Achievement> get achievements => _userRepository.getAchievements();

  int xpForLevel(String level) {
    return switch (level) {
      'Beginner' => 0,
      'Learner' => 2500,
      'Expert' => 7500,
      'Master' => 12000,
      'Grand Master' => 20000,
      _ => 0,
    };
  }
}
