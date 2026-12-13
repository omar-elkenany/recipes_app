import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'providers/app_providers.dart';

/// نقطة البداية.
///
/// بنجهز SharedPreferences قبل runApp لأن تحميلها async،
/// وبعدين بنديها للـProviderScope عشان أي provider يقرا منها.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final SharedPreferences preferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
      ],
      child: const RecipesApp(),
    ),
  );
}
