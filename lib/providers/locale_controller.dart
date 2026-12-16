import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app_providers.dart';

/// لغة التطبيق (عربي/إنجليزي). الاختيار بيتحفظ ويفضل بعد ما تقفل التطبيق.
class LocaleController extends Notifier<Locale> {
  @override
  Locale build() {
    final String code = ref.watch(localStorageProvider).languageCode;
    return code == 'en' ? const Locale('en') : const Locale('ar');
  }

  Future<void> toggle() async {
    final Locale next =
        state.languageCode == 'ar' ? const Locale('en') : const Locale('ar');
    state = next;
    await ref.read(localStorageProvider).saveLanguage(next.languageCode);
  }
}

final NotifierProvider<LocaleController, Locale> localeControllerProvider =
    NotifierProvider<LocaleController, Locale>(LocaleController.new);
