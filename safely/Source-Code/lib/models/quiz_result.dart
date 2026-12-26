class QuizResult {
  const QuizResult({
    this.id,
    required this.categoryId,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.percentage,
    required this.completedAt,
    this.categoryNameEn = '',
    this.categoryNameTa = '',
  });

  final int? id;
  final int categoryId;
  final int totalQuestions;
  final int correctAnswers;
  final double percentage;
  final String completedAt;
  final String categoryNameEn;
  final String categoryNameTa;

  String categoryName(String languageCode) =>
      languageCode == 'ta' ? categoryNameTa : categoryNameEn;

  DateTime? get completedAtLocal => DateTime.tryParse(completedAt)?.toLocal();

  factory QuizResult.fromMap(Map<String, Object?> map) {
    return QuizResult(
      id: (map['id'] as int?) ?? 0,
      categoryId: (map['category_id'] as int?) ?? 0,
      totalQuestions: (map['total_questions'] as int?) ?? 0,
      correctAnswers: (map['correct_answers'] as int?) ?? 0,
      percentage: ((map['percentage'] as num?) ?? 0).toDouble(),
      completedAt: (map['completed_at'] as String?) ?? '',
      categoryNameEn: (map['category_name_en'] as String?) ?? '',
      categoryNameTa: (map['category_name_ta'] as String?) ?? '',
    );
  }
}
