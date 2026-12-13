import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/meal_category.dart';
import '../models/meal_details.dart';
import '../models/meal_summary.dart';
import 'app_providers.dart';
import 'favorites_controller.dart';

/// أقسام الأكل (Beef / Seafood / Dessert ...) للشريط اللي فوق.
final FutureProvider<List<MealCategory>> categoriesProvider =
    FutureProvider<List<MealCategory>>(
  (ref) => ref.watch(mealApiServiceProvider).getCategories(),
);

/// تفاصيل وصفة واحدة. family يعني الـprovider ده بياخد باراميتر (الـid)،
/// وكل وصفة ليها نسخة مستقلة بتتحفظ لوحدها.
final mealDetailsProvider =
    FutureProvider.autoDispose.family<MealDetails, String>(
  (ref, String id) => ref.watch(mealApiServiceProvider).getMealDetails(id),
);

/// الوصفات اللي في المفضلة، بنجيبها من الـAPI بالـIDs المحفوظة محليًا.
final FutureProvider<List<MealSummary>> favoriteMealsProvider =
    FutureProvider<List<MealSummary>>((ref) async {
  final Set<String> ids = ref.watch(favoritesControllerProvider);
  if (ids.isEmpty) return const <MealSummary>[];
  return ref.watch(mealApiServiceProvider).getMealsByIds(ids.toList());
});
