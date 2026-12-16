import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipes_app/core/i18n/app_strings.dart';
import 'package:recipes_app/core/utils/validators.dart';

void main() {
  const AppStrings ar = AppStrings(Locale('ar'));
  const AppStrings en = AppStrings(Locale('en'));

  group('Validators.email', () {
    test('بيرفض الفاضي', () {
      expect(Validators.email('', ar), ar.emailRequired);
    });

    test('بيرفض إيميل من غير @', () {
      expect(Validators.email('omar.example.com', ar), ar.emailInvalid);
    });

    test('بيقبل إيميل صح', () {
      expect(Validators.email('omar@example.com', ar), isNull);
    });

    test('بيرجع الرسالة بالإنجليزي لو اللغة إنجليزي', () {
      expect(Validators.email('', en), en.emailRequired);
      expect(en.emailRequired, isNot(ar.emailRequired));
    });
  });

  group('Validators.password', () {
    test('بيرفض الباسورد القصير', () {
      expect(Validators.password('123', ar), ar.passwordTooShort);
    });

    test('بيقبل ٦ حروف', () {
      expect(Validators.password('123456', ar), isNull);
    });
  });
}
