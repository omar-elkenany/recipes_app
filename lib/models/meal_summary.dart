import '../core/utils/json_helpers.dart';

/// وصفة مختصرة: اللي بيظهر في القايمة أو الشبكة.
class MealSummary {
  const MealSummary({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    this.category,
    this.area,
  });

  final String id;
  final String name;
  final String thumbnailUrl;
  final String? category;
  final String? area;

  /// بنحول الـJSON (Map) لكائن Dart. كل موديل لازم يكون فيه fromJson.
  factory MealSummary.fromJson(Map<String, dynamic> json) {
    return MealSummary(
      id: readString(json['idMeal']),
      name: readString(json['strMeal']),
      thumbnailUrl: readString(json['strMealThumb']),
      category: readNullableString(json['strCategory']),
      area: readNullableString(json['strArea']),
    );
  }

  String get subtitle {
    if (category != null && area != null) return '$category • $area';
    return category ?? area ?? 'وصفة';
  }
}
