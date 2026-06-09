import '../data/mock/mock_data.dart';
import '../models/leaderboard_entry.dart';

enum LeaderboardPeriod { daily, weekly, monthly, category }

class LeaderboardController {
  List<LeaderboardEntry> entriesFor(LeaderboardPeriod period) {
    final entries = [...MockData.leaderboard];
    switch (period) {
      case LeaderboardPeriod.daily:
        return entries;
      case LeaderboardPeriod.weekly:
        return entries.map((entry) => LeaderboardEntry(
              rank: entry.rank,
              name: entry.name,
              college: entry.college,
              xp: entry.xp + 420,
              accuracy: entry.accuracy,
              title: entry.title,
            )).toList();
      case LeaderboardPeriod.monthly:
        return entries.map((entry) => LeaderboardEntry(
              rank: entry.rank,
              name: entry.name,
              college: entry.college,
              xp: entry.xp + 1800,
              accuracy: entry.accuracy,
              title: entry.title,
            )).toList();
      case LeaderboardPeriod.category:
        return entries.reversed.toList();
    }
  }
}
