import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';
import '../providers/locale_controller.dart';

/// زرار تبديل اللغة. بيعرض اللغة التانية اللي هتتحول لها.
class LanguageToggleButton extends ConsumerWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppStrings s = AppStrings.of(context);
    return IconButton(
      tooltip: s.languageTooltip,
      onPressed: () => ref.read(localeControllerProvider.notifier).toggle(),
      icon: const Icon(Icons.translate_rounded),
    );
  }
}
