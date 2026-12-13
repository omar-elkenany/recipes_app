import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/meal_summary.dart';
import '../providers/details_providers.dart';
import '../router/app_routes.dart';
import '../widgets/async_value_view.dart';
import '../widgets/meal_list_tile.dart';
import '../widgets/state_views.dart';

/// شاشة المفضلة: بتقرا الـIDs المحفوظة محليًا وبتجيب تفاصيلها من الـAPI.
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<MealSummary>> favorites =
        ref.watch(favoriteMealsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('المفضلة')),
      body: AsyncValueView<List<MealSummary>>(
        value: favorites,
        loadingLabel: 'بنجيب المفضلة...',
        onRetry: () => ref.invalidate(favoriteMealsProvider),
        isEmptyCheck: (List<MealSummary> data) => data.isEmpty,
        emptyBuilder: (BuildContext context) => EmptyView(
          title: 'لسه مفيش مفضلة',
          message: 'دوس على القلب في أي وصفة، وهتلاقيها هنا حتى بعد ما تقفل التطبيق.',
          actionLabel: 'اختار وصفات',
          onAction: () => context.goNamed(AppRoutes.homeName),
        ),
        builder: (BuildContext context, List<MealSummary> data) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: data.length,
            itemBuilder: (BuildContext context, int index) {
              final MealSummary meal = data[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: MealListTile(
                  meal: meal,
                  onTap: () => context.pushNamed(
                    AppRoutes.mealDetailsName,
                    pathParameters: <String, String>{'id': meal.id},
                    extra: meal,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
