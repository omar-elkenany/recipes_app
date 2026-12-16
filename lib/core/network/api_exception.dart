import 'package:dio/dio.dart';

/// نوع الخطأ، من غير أي نص جاهز.
///
/// الفايدة: النص بيتحدد وقت العرض حسب لغة التطبيق (عربي/إنجليزي)،
/// فالطبقة اللي بتتكلم مع الشبكة مش محتاجة تعرف لغة الواجهة.
enum ApiErrorCode {
  timeout,
  offline,
  insecure,
  cancelled,
  notFound,
  server,
  forbidden,
  http,
  malformed,
  mealMissing,
  unknown,
}

/// خطأ بنفهمه، بنلف فيه كل مشاكل الشبكة عشان الشاشات متعرفش حاجة عن dio.
class ApiException implements Exception {
  const ApiException(this.code, {this.statusCode});

  final ApiErrorCode code;
  final int? statusCode;

  @override
  String toString() => 'ApiException($code, statusCode: $statusCode)';
}

/// هنا بنعالج DioException: بنفرق بين مفيش نت، والوقت خلص، والسيرفر رجع خطأ.
ApiException mapDioException(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const ApiException(ApiErrorCode.timeout);
    case DioExceptionType.connectionError:
      return const ApiException(ApiErrorCode.offline);
    case DioExceptionType.badCertificate:
      return const ApiException(ApiErrorCode.insecure);
    case DioExceptionType.cancel:
      return const ApiException(ApiErrorCode.cancelled);
    case DioExceptionType.badResponse:
      final int? status = error.response?.statusCode;
      if (status == 404) return const ApiException(ApiErrorCode.notFound, statusCode: 404);
      if (status != null && status >= 500) {
        return ApiException(ApiErrorCode.server, statusCode: status);
      }
      if (status == 401 || status == 403) {
        return ApiException(ApiErrorCode.forbidden, statusCode: status);
      }
      return ApiException(ApiErrorCode.http, statusCode: status);
    case DioExceptionType.unknown:
      return const ApiException(ApiErrorCode.unknown);
  }
}
