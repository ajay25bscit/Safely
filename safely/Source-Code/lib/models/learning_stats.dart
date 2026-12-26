/// Aggregated learning and quiz statistics shown on the Progress screen.
class LearningStats {
  const LearningStats({
    required this.totalTopics,
    required this.completedTopics,
    required this.quizAttempts,
    required this.bestScore,
    required this.bookmarksCount,
    required this.categoriesStarted,
  });

  final int totalTopics;
  final int completedTopics;
  final int quizAttempts;

  /// Best quiz percentage (0-100) across all attempts, or 0 when none exist.
  final double bestScore;
  final int bookmarksCount;

  /// Number of categories with at least one completed topic or quiz attempt.
  final int categoriesStarted;

  double get completionPercentage =>
      totalTopics == 0 ? 0 : (completedTopics / totalTopics) * 100;

  bool get hasActivity => completedTopics > 0 || quizAttempts > 0;
}
