class Topic {
  const Topic({
    required this.id,
    required this.categoryId,
    required this.titleEn,
    required this.titleTa,
    required this.introductionEn,
    required this.introductionTa,
    required this.meaningEn,
    required this.meaningTa,
    required this.rightsEn,
    required this.rightsTa,
    required this.exampleEn,
    required this.exampleTa,
    required this.actionsEn,
    required this.actionsTa,
    required this.nextStepsEn,
    required this.nextStepsTa,
    required this.precautionsEn,
    required this.precautionsTa,
    required this.sourceReference,
    required this.lastReviewed,
    this.keywordsEn = '',
    this.keywordsTa = '',
    this.sortOrder = 0,
    this.categoryNameEn = '',
    this.categoryNameTa = '',
  });

  final int id;
  final int categoryId;
  final String titleEn;
  final String titleTa;
  final String introductionEn;
  final String introductionTa;
  final String meaningEn;
  final String meaningTa;
  final String rightsEn;
  final String rightsTa;
  final String exampleEn;
  final String exampleTa;
  final String actionsEn;
  final String actionsTa;
  final String nextStepsEn;
  final String nextStepsTa;
  final String precautionsEn;
  final String precautionsTa;
  final String sourceReference;
  final String lastReviewed;
  final String keywordsEn;
  final String keywordsTa;
  final int sortOrder;
  final String categoryNameEn;
  final String categoryNameTa;

  String title(String languageCode) => languageCode == 'ta' ? titleTa : titleEn;
  String introduction(String languageCode) =>
      languageCode == 'ta' ? introductionTa : introductionEn;
  String meaning(String languageCode) =>
      languageCode == 'ta' ? meaningTa : meaningEn;
  String rights(String languageCode) =>
      languageCode == 'ta' ? rightsTa : rightsEn;
  String example(String languageCode) =>
      languageCode == 'ta' ? exampleTa : exampleEn;
  String actions(String languageCode) =>
      languageCode == 'ta' ? actionsTa : actionsEn;
  String nextSteps(String languageCode) =>
      languageCode == 'ta' ? nextStepsTa : nextStepsEn;
  String precautions(String languageCode) =>
      languageCode == 'ta' ? precautionsTa : precautionsEn;
  String categoryName(String languageCode) =>
      languageCode == 'ta' ? categoryNameTa : categoryNameEn;

  /// Approximate reading time in minutes (at least one).
  int readingMinutes(String languageCode) {
    final text = [
      introduction(languageCode),
      meaning(languageCode),
      rights(languageCode),
      example(languageCode),
      actions(languageCode),
      nextSteps(languageCode),
      precautions(languageCode),
    ].join(' ');
    final words = text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
    return (words / 180).ceil().clamp(1, 60);
  }

  factory Topic.fromMap(Map<String, Object?> map) {
    return Topic(
      id: map['id'] as int,
      categoryId: (map['category_id'] as int?) ?? 0,
      titleEn: (map['title_en'] as String?) ?? '',
      titleTa: (map['title_ta'] as String?) ?? '',
      introductionEn: (map['introduction_en'] as String?) ?? '',
      introductionTa: (map['introduction_ta'] as String?) ?? '',
      meaningEn: (map['meaning_en'] as String?) ?? '',
      meaningTa: (map['meaning_ta'] as String?) ?? '',
      rightsEn: (map['rights_en'] as String?) ?? '',
      rightsTa: (map['rights_ta'] as String?) ?? '',
      exampleEn: (map['example_en'] as String?) ?? '',
      exampleTa: (map['example_ta'] as String?) ?? '',
      actionsEn: (map['actions_en'] as String?) ?? '',
      actionsTa: (map['actions_ta'] as String?) ?? '',
      nextStepsEn: (map['next_steps_en'] as String?) ?? '',
      nextStepsTa: (map['next_steps_ta'] as String?) ?? '',
      precautionsEn: (map['precautions_en'] as String?) ?? '',
      precautionsTa: (map['precautions_ta'] as String?) ?? '',
      sourceReference: (map['source_reference'] as String?) ?? '',
      lastReviewed: (map['last_reviewed'] as String?) ?? '',
      keywordsEn: (map['keywords_en'] as String?) ?? '',
      keywordsTa: (map['keywords_ta'] as String?) ?? '',
      sortOrder: (map['sort_order'] as int?) ?? 0,
      categoryNameEn: (map['category_name_en'] as String?) ?? '',
      categoryNameTa: (map['category_name_ta'] as String?) ?? '',
    );
  }

  Map<String, Object?> toMap() => {
    'id': id,
    'category_id': categoryId,
    'title_en': titleEn,
    'title_ta': titleTa,
    'introduction_en': introductionEn,
    'introduction_ta': introductionTa,
    'meaning_en': meaningEn,
    'meaning_ta': meaningTa,
    'rights_en': rightsEn,
    'rights_ta': rightsTa,
    'example_en': exampleEn,
    'example_ta': exampleTa,
    'actions_en': actionsEn,
    'actions_ta': actionsTa,
    'next_steps_en': nextStepsEn,
    'next_steps_ta': nextStepsTa,
    'precautions_en': precautionsEn,
    'precautions_ta': precautionsTa,
    'source_reference': sourceReference,
    'last_reviewed': lastReviewed,
    'keywords_en': keywordsEn,
    'keywords_ta': keywordsTa,
    'sort_order': sortOrder,
  };
}
