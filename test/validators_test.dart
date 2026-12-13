import 'package:flutter_test/flutter_test.dart';
import 'package:recipes_app/core/utils/validators.dart';

void main() {
  group('Validators.email', () {
    test('بيرفض الفاضي', () {
      expect(Validators.email(''), isNotNull);
    });

    test('بيرفض إيميل من غير @', () {
      expect(Validators.email('omar.example.com'), isNotNull);
    });

    test('بيقبل إيميل صح', () {
      expect(Validators.email('omar@example.com'), isNull);
    });
  });

  group('Validators.password', () {
    test('بيرفض الباسورد القصير', () {
      expect(Validators.password('123'), 'الباسورد لازم ٦ حروف على الأقل');
    });

    test('بيقبل ٦ حروف', () {
      expect(Validators.password('123456'), isNull);
    });
  });
}
