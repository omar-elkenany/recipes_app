import '../i18n/app_strings.dart';

/// قواعد التحقق اللي الفورم بيستخدمها.
///
/// كل دالة بترجع null لو القيمة صح، أو رسالة خطأ بلغة التطبيق الحالية.
class Validators {
  const Validators._();

  static final RegExp _emailPattern = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

  static String? email(String? value, AppStrings strings) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) return strings.emailRequired;
    if (!_emailPattern.hasMatch(text)) return strings.emailInvalid;
    return null;
  }

  static String? password(String? value, AppStrings strings) {
    final String text = value ?? '';
    if (text.isEmpty) return strings.passwordRequired;
    if (text.length < 6) return strings.passwordTooShort;
    return null;
  }

  static String? required(String? value, AppStrings strings) {
    if ((value ?? '').trim().isEmpty) return strings.fieldRequired;
    return null;
  }
}
