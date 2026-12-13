import 'package:flutter_test/flutter_test.dart';
import 'package:recipes_app/models/meal_details.dart';
import 'package:recipes_app/models/meal_summary.dart';

void main() {
  test('MealSummary.fromJson بيقرا الحقول الصح', () {
    final MealSummary meal = MealSummary.fromJson(<String, dynamic>{
      'idMeal': '52771',
      'strMeal': 'Spicy Arrabiata Penne',
      'strMealThumb': 'https://example.com/pasta.jpg',
      'strCategory': 'Vegetarian',
      'strArea': 'Italian',
    });

    expect(meal.id, '52771');
    expect(meal.name, 'Spicy Arrabiata Penne');
    expect(meal.category, 'Vegetarian');
  });

  test('MealDetails.fromJson بيجمع المكونات ويقسم الخطوات', () {
    final MealDetails details = MealDetails.fromJson(<String, dynamic>{
      'idMeal': '1',
      'strMeal': 'Test',
      'strMealThumb': 'https://example.com/x.jpg',
      'strInstructions': 'First step.\r\nSecond step.\r\n\r\nThird step.',
      'strIngredient1': 'Salt',
      'strMeasure1': '1 tsp',
      'strIngredient2': 'Water',
      'strMeasure2': '2 cups',
      'strIngredient3': '',
      'strMeasure3': '',
    });

    expect(details.ingredients.length, 2);
    expect(details.ingredients.first.name, 'Salt');
    expect(details.steps.length, 3);
  });
}
