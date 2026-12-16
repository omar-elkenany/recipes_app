import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';
import '../models/meal_details.dart';
import 'section_header.dart';

/// محتوى شاشة التفاصيل: الاسم، شرائح المعلومات، المقادير، والخطوات.
class MealDetailsBody extends StatelessWidget {
  const MealDetailsBody({super.key, required this.details});

  final MealDetails details;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppStrings s = AppStrings.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            details.name,
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              if (details.category != null)
                _InfoChip(
                  icon: Icons.local_dining_rounded,
                  label: details.category!,
                ),
              if (details.area != null)
                _InfoChip(icon: Icons.public_rounded, label: details.area!),
              _InfoChip(
                icon: Icons.format_list_bulleted_rounded,
                label: s.ingredientsCount(details.ingredients.length),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: s.ingredientsTitle,
            icon: Icons.shopping_basket_outlined,
          ),
          ...details.ingredients.map(
            (Ingredient ingredient) => _IngredientRow(ingredient: ingredient),
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: s.stepsTitle,
            icon: Icons.menu_book_outlined,
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: details.steps.length,
            itemBuilder: (BuildContext context, int index) => _StepRow(
              number: index + 1,
              text: details.steps[index],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Chip(
      avatar: Icon(icon, size: 18, color: theme.colorScheme.primary),
      label: Text(label),
    );
  }
}

class _IngredientRow extends StatelessWidget {
  const _IngredientRow({required this.ingredient});

  final Ingredient ingredient;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.check_circle_outline_rounded,
            size: 18,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(ingredient.name, style: theme.textTheme.bodyLarge),
          ),
          if (ingredient.measure.isNotEmpty)
            // الكميات إنجليزي وفيها أرقام، فبنخلي اتجاهها LTR
            // عشان "1 pound" متتقلبش وتبقى "pound 1".
            Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                ingredient.measure,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          CircleAvatar(
            radius: 13,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Text(
              '$number',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.left,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
