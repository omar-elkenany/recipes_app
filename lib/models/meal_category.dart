import '../core/utils/json_helpers.dart';

/// قسم من أقسام الأكل (Beef, Seafood, Dessert ...).
class MealCategory {
  const MealCategory({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    this.description,
  });

  final String id;
  final String name;
  final String thumbnailUrl;
  final String? description;

  factory MealCategory.fromJson(Map<String, dynamic> json) {
    return MealCategory(
      id: readString(json['idCategory']),
      name: readString(json['strCategory']),
      thumbnailUrl: readString(json['strCategoryThumb']),
      description: readNullableString(json['strCategoryDescription']),
    );
  }
}
