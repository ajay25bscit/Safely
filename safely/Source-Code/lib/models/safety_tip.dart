class SafetyTip {
  const SafetyTip({
    required this.id,
    required this.titleEn,
    required this.titleTa,
    required this.descriptionEn,
    required this.descriptionTa,
  });

  final int id;
  final String titleEn;
  final String titleTa;
  final String descriptionEn;
  final String descriptionTa;

  String title(String languageCode) => languageCode == 'ta' ? titleTa : titleEn;
  String description(String languageCode) =>
      languageCode == 'ta' ? descriptionTa : descriptionEn;

  factory SafetyTip.fromMap(Map<String, Object?> map) {
    return SafetyTip(
      id: map['id'] as int,
      titleEn: (map['title_en'] as String?) ?? '',
      titleTa: (map['title_ta'] as String?) ?? '',
      descriptionEn: (map['description_en'] as String?) ?? '',
      descriptionTa: (map['description_ta'] as String?) ?? '',
    );
  }
}
