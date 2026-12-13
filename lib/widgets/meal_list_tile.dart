import 'package:material_ui/material_ui.dart';

import '../models/meal_summary.dart';
import 'favorite_toggle_button.dart';
import 'meal_network_image.dart';

/// صف الوصفة في قايمة (بستخدمه في المفضلة).
class MealListTile extends StatelessWidget {
  const MealListTile({super.key, required this.meal, required this.onTap});

  final MealSummary meal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  height: 88,
                  width: 88,
                  child: Hero(
                    tag: 'meal-image-${meal.id}',
                    child: MealNetworkImage(url: meal.thumbnailUrl),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      meal.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      meal.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              FavoriteToggleButton(mealId: meal.id),
            ],
          ),
        ),
      ),
    );
  }
}
