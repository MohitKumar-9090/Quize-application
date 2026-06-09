class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.unlocked,
    required this.progress,
  });

  final String id;
  final String title;
  final String description;
  final String iconName;
  final bool unlocked;
  final double progress;
}
