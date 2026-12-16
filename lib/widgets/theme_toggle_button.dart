import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';
import '../providers/theme_controller.dart';

/// زرار الوضع الليلي. الاختيار بيتحفظ، فالتطبيق بيفتح على نفس الوضع.
class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeMode mode = ref.watch(themeControllerProvider);
    final bool isDark = mode == ThemeMode.dark;
    final AppStrings s = AppStrings.of(context);

    return IconButton(
      tooltip: isDark ? s.darkModeOn : s.darkModeOff,
      onPressed: () => ref.read(themeControllerProvider.notifier).toggle(),
      icon: Icon(
        isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
      ),
    );
  }
}
