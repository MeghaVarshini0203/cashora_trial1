/// A daily ATM safety task or quiz challenge for Cashora.
class DailyChallengeItem {
  const DailyChallengeItem({
    required this.id,
    required this.title,
    required this.description,
    required this.points,
    required this.isQuestion,
    this.options = const <String>[],
    this.correctOptionIndex,
    this.explanation,
  });

  final String id;
  final String title;
  final String description;
  final int points;
  final bool isQuestion;
  final List<String> options;
  final int? correctOptionIndex;
  final String? explanation;
}

/// Reward badge unlocked by earning points and maintaining daily streaks.
class ChallengeReward {
  const ChallengeReward({
    required this.id,
    required this.title,
    required this.requirement,
    required this.requiredPoints,
    required this.requiredStreak,
  });

  final String id;
  final String title;
  final String requirement;
  final int requiredPoints;
  final int requiredStreak;
}
