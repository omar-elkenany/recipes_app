/// قواعد التحقق اللي الفورم بيستخدمها.
///
/// كل دالة بترجع null لو القيمة صح، أو رسالة خطأ بالعربي لو غلط.
class Validators {
  const Validators._();

  static final RegExp _emailPattern = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

  static String? email(String? value) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) return 'اكتب الإيميل الأول';
    if (!_emailPattern.hasMatch(text)) {
      return 'الإيميل مش صحيح، لازم يكون فيه @ وبعده نقطة';
    }
    return null;
  }

  static String? password(String? value) {
    final String text = value ?? '';
    if (text.isEmpty) return 'اكتب الباسورد';
    if (text.length < 6) return 'الباسورد لازم ٦ حروف على الأقل';
    return null;
  }

  static String? required(String? value, {String message = 'الحقل ده مطلوب'}) {
    if ((value ?? '').trim().isEmpty) return message;
    return null;
  }
}
