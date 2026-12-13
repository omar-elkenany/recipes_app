import '../network/api_exception.dart';

/// بيحول أي خطأ لرسالة عربي تنفع تتعرض للمستخدم.
String describeError(Object error) {
  if (error is ApiException) return error.message;
  return 'حصل خطأ غير متوقع. جرب تاني.';
}
