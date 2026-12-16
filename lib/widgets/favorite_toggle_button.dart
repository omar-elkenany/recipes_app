import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';
import '../providers/favorites_controller.dart';

/// زرار القلب. بياخد حالته من الـprovider،
/// فلما تدوس عليه في أي شاشة، كل الشاشات التانية بتتحدث.
class FavoriteToggleButton extends ConsumerWidget {
  const FavoriteToggleButton({
    super.key,
    required this.mealId,
    this.compact = false,
  });

  final String mealId;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isFavorite =
        ref.watch(favoritesControllerProvider).contains(mealId);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final AppStrings s = AppStrings.of(context);

    return Tooltip(
      message: isFavorite ? s.removeFromFavorites : s.addToFavorites,
      child: Material(
        color: scheme.surface.withValues(alpha: 0.92),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () =>
              ref.read(favoritesControllerProvider.notifier).toggle(mealId),
          child: Padding(
            padding: EdgeInsets.all(compact ? 6 : 10),
            child: Icon(
              isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              size: compact ? 18 : 22,
              color: isFavorite ? scheme.primary : scheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
