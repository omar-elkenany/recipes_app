import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/i18n/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'providers/locale_controller.dart';
import 'providers/theme_controller.dart';
import 'router/app_router.dart';

/// جذر التطبيق: بوصلة الثيم، واللغة العربية، والراوتر.
class RecipesApp extends ConsumerWidget {
  const RecipesApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GoRouter router = ref.watch(routerProvider);
    final ThemeMode themeMode = ref.watch(themeControllerProvider);
    final Locale locale = ref.watch(localeControllerProvider);
    final AppStrings strings = AppStrings(locale);

    return MaterialApp.router(
      title: strings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: router,
      locale: locale,
      supportedLocales: AppStrings.supportedLocales,
      localizationsDelegates: <LocalizationsDelegate<dynamic>>[
        ...GlobalMaterialLocalizations.delegates,
        AppStrings.delegate,
      ],
    );
  }
}
