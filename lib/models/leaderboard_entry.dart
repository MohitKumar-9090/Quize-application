class LeaderboardEntry {
  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.college,
    required this.xp,
    required this.accuracy,
    required this.title,
  });

  final int rank;
  final String name;
  final String college;
  final int xp;
  final double accuracy;
  final String title;
}
