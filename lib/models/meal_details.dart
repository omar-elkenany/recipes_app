import '../core/utils/json_helpers.dart';

/// مكوّن واحد: اسمه والكمية بتاعته.
class Ingredient {
  const Ingredient({required this.name, required this.measure});

  final String name;
  final String measure;
}

/// تفاصيل الوصفة الكاملة: المكونات والخطوات.
class MealDetails {
  const MealDetails({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    required this.instructions,
    required this.ingredients,
    this.category,
    this.area,
    this.youtubeUrl,
  });

  final String id;
  final String name;
  final String thumbnailUrl;
  final String instructions;
  final List<Ingredient> ingredients;
  final String? category;
  final String? area;
  final String? youtubeUrl;

  factory MealDetails.fromJson(Map<String, dynamic> json) {
    final List<Ingredient> ingredients = <Ingredient>[];

    // الـAPI بيرجع 20 حقل: strIngredient1 .. strIngredient20
    // وكل واحد جنبه strMeasure1 .. strMeasure20.
    for (int index = 1; index <= 20; index++) {
      final String name = readString(json['strIngredient$index']);
      if (name.isEmpty) continue;
      ingredients.add(
        Ingredient(
          name: name,
          measure: readString(json['strMeasure$index']),
        ),
      );
    }

    return MealDetails(
      id: readString(json['idMeal']),
      name: readString(json['strMeal']),
      thumbnailUrl: readString(json['strMealThumb']),
      instructions: readString(json['strInstructions']),
      ingredients: ingredients,
      category: readNullableString(json['strCategory']),
      area: readNullableString(json['strArea']),
      youtubeUrl: readNullableString(json['strYoutube']),
    );
  }

  /// بنقسم التعليمات لخطوات، سطر سطر، ونشيل السطور الفاضية.
  List<String> get steps {
    return instructions
        .split(RegExp(r'\r\n|\r|\n'))
        .map((String line) => line.trim())
        .where((String line) => line.isNotEmpty)
        .toList();
  }
}
