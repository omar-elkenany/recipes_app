import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_providers.dart';

/// المفضلة: قايمة IDs محفوظة محليًا، فأي شاشة تقرا منها تتحدث لوحدها.
class FavoritesController extends Notifier<Set<String>> {
  @override
  Set<String> build() => ref.watch(localStorageProvider).favoriteIds;

  bool isFavorite(String mealId) => state.contains(mealId);

  Future<void> toggle(String mealId) async {
    final Set<String> next = <String>{...state};
    if (!next.remove(mealId)) {
      next.add(mealId);
    }
    state = next;
    await ref.read(localStorageProvider).saveFavorites(next);
  }
}

final NotifierProvider<FavoritesController, Set<String>>
    favoritesControllerProvider =
    NotifierProvider<FavoritesController, Set<String>>(FavoritesController.new);
