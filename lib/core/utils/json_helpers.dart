/// دوال صغيرة بنستخدمها في كل الموديلات عشان نقرا قيمة من JSON بأمان.
///
/// الـAPI بيرجع أحيانًا null أو نص فاضي، فبدل ما نكرر نفس الشرط
/// في كل موديل، بنكتبه مرة واحدة هنا.
String readString(Object? value) {
  if (value is String) {
    final String text = value.trim();
    if (text.isNotEmpty) return text;
  }
  return '';
}

String? readNullableString(Object? value) {
  final String text = readString(value);
  return text.isEmpty ? null : text;
}
