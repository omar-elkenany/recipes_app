import '../i18n/app_strings.dart';
import '../network/api_exception.dart';

/// بيحول أي خطأ لرسالة تنفع تتعرض للمستخدم، بلغة التطبيق الحالية.
String describeError(Object error, AppStrings strings) {
  if (error is ApiException) {
    switch (error.code) {
      case ApiErrorCode.timeout:
        return strings.errorTimeout;
      case ApiErrorCode.offline:
        return strings.errorOffline;
      case ApiErrorCode.insecure:
        return strings.errorInsecure;
      case ApiErrorCode.cancelled:
        return strings.errorCancelled;
      case ApiErrorCode.notFound:
        return strings.errorNotFound;
      case ApiErrorCode.server:
        return strings.errorServer(error.statusCode);
      case ApiErrorCode.forbidden:
        return strings.errorForbidden(error.statusCode);
      case ApiErrorCode.http:
        return strings.errorHttp(error.statusCode);
      case ApiErrorCode.malformed:
        return strings.errorMalformed;
      case ApiErrorCode.mealMissing:
        return strings.errorMealMissing;
      case ApiErrorCode.unknown:
        return strings.errorUnknown;
    }
  }
  return strings.errorUnexpected;
}
