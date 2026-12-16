import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';
import '../models/meal_details.dart';
import '../models/meal_summary.dart';
import '../providers/details_providers.dart';
import '../widgets/async_value_view.dart';
import '../widgets/favorite_toggle_button.dart';
import '../widgets/meal_details_body.dart';
import '../widgets/meal_network_image.dart';

/// شاشة تفاصيل الوصفة. بتستقبل الـid من المسار،
/// وpreview (اختياري) من الشاشة اللي قبلها عشان الصورة تظهر على طول.
class MealDetailsScreen extends ConsumerWidget {
  const MealDetailsScreen({
    super.key,
    required this.mealId,
    this.preview,
  });

  final String mealId;
  final MealSummary? preview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<MealDetails> details =
        ref.watch(mealDetailsProvider(mealId));
    final String imageUrl =
        details.value?.thumbnailUrl ?? preview?.thumbnailUrl ?? '';

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            expandedHeight: 260,
            actions: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FavoriteToggleButton(mealId: mealId),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'meal-image-$mealId',
                child: MealNetworkImage(url: imageUrl),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: AsyncValueView<MealDetails>(
              value: details,
              loadingLabel: AppStrings.of(context).loadingDetails,
              onRetry: () => ref.invalidate(mealDetailsProvider(mealId)),
              builder: (BuildContext context, MealDetails data) =>
                  MealDetailsBody(details: data),
            ),
          ),
        ],
      ),
    );
  }
}
