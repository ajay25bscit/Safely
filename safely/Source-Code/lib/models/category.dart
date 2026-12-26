class Category {
  const Category({
    required this.id,
    required this.nameEn,
    required this.nameTa,
    required this.descriptionEn,
    required this.descriptionTa,
    required this.icon,
    this.sortOrder = 0,
    this.topicCount = 0,
  });

  final int id;
  final String nameEn;
  final String nameTa;
  final String descriptionEn;
  final String descriptionTa;
  final String icon;
  final int sortOrder;
  final int topicCount;

  String name(String languageCode) => languageCode == 'ta' ? nameTa : nameEn;

  String description(String languageCode) =>
      languageCode == 'ta' ? descriptionTa : descriptionEn;

  factory Category.fromMap(Map<String, Object?> map) {
    return Category(
      id: map['id'] as int,
      nameEn: (map['name_en'] as String?) ?? '',
      nameTa: (map['name_ta'] as String?) ?? '',
      descriptionEn: (map['description_en'] as String?) ?? '',
      descriptionTa: (map['description_ta'] as String?) ?? '',
      icon: (map['icon'] as String?) ?? 'personal',
      sortOrder: (map['sort_order'] as int?) ?? 0,
      topicCount: (map['topic_count'] as int?) ?? 0,
    );
  }

  Map<String, Object?> toMap() => {
    'id': id,
    'name_en': nameEn,
    'name_ta': nameTa,
    'description_en': descriptionEn,
    'description_ta': descriptionTa,
    'icon': icon,
    'sort_order': sortOrder,
  };
}
