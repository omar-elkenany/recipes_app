import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';
import '../models/meal_category.dart';
import '../providers/details_providers.dart';

/// شريط أفقي بأقسام الأكل. اختيار قسم بيغير القايمة اللي تحت.
class CategoryFilterBar extends ConsumerWidget {
  const CategoryFilterBar({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
  });

  final String? selectedCategory;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppStrings s = AppStrings.of(context);
    final AsyncValue<List<MealCategory>> categories =
        ref.watch(categoriesProvider);
    final List<MealCategory> items = categories.value ?? const <MealCategory>[];

    // لو الأقسام لسه بتحمل أو حصل خطأ، بنخفي الشريط ومش بنزعج المستخدم.
    if (items.isEmpty) return const SizedBox(height: 8);

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length + 1,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: 8),
        itemBuilder: (BuildContext context, int index) {
          if (index == 0) {
            return ChoiceChip(
              label: Text(s.allCategories),
              selected: selectedCategory == null,
              onSelected: (bool _) => onSelected(null),
            );
          }
          final MealCategory category = items[index - 1];
          return ChoiceChip(
            label: Text(category.name),
            selected: selectedCategory == category.name,
            onSelected: (bool _) => onSelected(category.name),
          );
        },
      ),
    );
  }
}
