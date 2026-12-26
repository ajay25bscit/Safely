class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.categoryId,
    required this.questionEn,
    required this.questionTa,
    required this.optionsEn,
    required this.optionsTa,
    required this.correctAnswer,
    required this.explanationEn,
    required this.explanationTa,
  });

  final int id;
  final int categoryId;
  final String questionEn;
  final String questionTa;
  final List<String> optionsEn;
  final List<String> optionsTa;

  /// Zero-based index (0-3) of the correct option.
  final int correctAnswer;
  final String explanationEn;
  final String explanationTa;

  String question(String languageCode) =>
      languageCode == 'ta' ? questionTa : questionEn;

  List<String> options(String languageCode) =>
      languageCode == 'ta' ? optionsTa : optionsEn;

  String explanation(String languageCode) =>
      languageCode == 'ta' ? explanationTa : explanationEn;

  static List<String> _options(Map<String, Object?> map, String suffix) => [
    (map['option1_$suffix'] as String?) ?? '',
    (map['option2_$suffix'] as String?) ?? '',
    (map['option3_$suffix'] as String?) ?? '',
    (map['option4_$suffix'] as String?) ?? '',
  ];

  factory QuizQuestion.fromMap(Map<String, Object?> map) {
    return QuizQuestion(
      id: map['id'] as int,
      categoryId: (map['category_id'] as int?) ?? 0,
      questionEn: (map['question_en'] as String?) ?? '',
      questionTa: (map['question_ta'] as String?) ?? '',
      optionsEn: _options(map, 'en'),
      optionsTa: _options(map, 'ta'),
      correctAnswer: ((map['correct_answer'] as int?) ?? 0).clamp(0, 3),
      explanationEn: (map['explanation_en'] as String?) ?? '',
      explanationTa: (map['explanation_ta'] as String?) ?? '',
    );
  }
}
