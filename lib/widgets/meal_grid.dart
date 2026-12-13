import 'package:material_ui/material_ui.dart';

import '../models/meal_summary.dart';
import 'meal_card.dart';

/// شبكة الوصفات. عدد الأعمدة بيتغير حسب عرض الشاشة،
/// فمفيش overflow على موبايل صغير ولا على تابلت.
class MealGrid extends StatelessWidget {
  const MealGrid({
    super.key,
    required this.meals,
    required this.onMealTap,
    this.controller,
    this.trailingLoader = false,
  });

  final List<MealSummary> meals;
  final ValueChanged<MealSummary> onMealTap;
  final ScrollController? controller;
  final bool trailingLoader;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final int columns = width >= 900
            ? 4
            : width >= 600
                ? 3
                : 2;

        return GridView.builder(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          physics: const AlwaysScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.82,
          ),
          itemCount: meals.length + (trailingLoader ? 1 : 0),
          itemBuilder: (BuildContext context, int index) {
            if (index >= meals.length) {
              return const Center(
                child: SizedBox(
                  height: 28,
                  width: 28,
                  child: CircularProgressIndicator(strokeWidth: 2.6),
                ),
              );
            }
            final MealSummary meal = meals[index];
            return MealCard(
              meal: meal,
              onTap: () => onMealTap(meal),
            );
          },
        );
      },
    );
  }
}
