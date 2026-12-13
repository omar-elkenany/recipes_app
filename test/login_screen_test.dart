import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipes_app/providers/app_providers.dart';
import 'package:recipes_app/screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('بيطلع رسائل خطأ لو الحقول فاضية', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(preferences),
        ],
        child: const MaterialApp(home: LoginScreen()),
      ),
    );

    await tester.tap(find.text('دخول'));
    await tester.pump();

    expect(find.text('اكتب الإيميل الأول'), findsOneWidget);
    expect(find.text('اكتب الباسورد'), findsOneWidget);
  });
}
