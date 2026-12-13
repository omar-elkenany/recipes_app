import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app_providers.dart';

/// الوضع الليلي: بيتحفظ في shared_preferences ويفضل بعد ما نقفل التطبيق.
class ThemeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final bool isDark = ref.watch(localStorageProvider).isDarkMode;
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> toggle() async {
    final bool nextIsDark = state != ThemeMode.dark;
    await ref.read(localStorageProvider).saveDarkMode(nextIsDark);
    state = nextIsDark ? ThemeMode.dark : ThemeMode.light;
  }
}

final NotifierProvider<ThemeController, ThemeMode> themeControllerProvider =
    NotifierProvider<ThemeController, ThemeMode>(ThemeController.new);
