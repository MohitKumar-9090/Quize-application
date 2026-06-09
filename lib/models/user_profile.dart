class UserProfile {
  const UserProfile({
    required this.name,
    required this.college,
    required this.department,
    required this.email,
    required this.avatarInitials,
    required this.xp,
    required this.rank,
    required this.streak,
    required this.level,
    required this.quizHistory,
  });

  final String name;
  final String college;
  final String department;
  final String email;
  final String avatarInitials;
  final int xp;
  final int rank;
  final int streak;
  final String level;
  final List<QuizHistoryItem> quizHistory;
}

class QuizHistoryItem {
  const QuizHistoryItem({
    required this.title,
    required this.score,
    required this.accuracy,
    required this.completedAt,
  });

  final String title;
  final int score;
  final double accuracy;
  final DateTime completedAt;
}
