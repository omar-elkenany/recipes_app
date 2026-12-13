import 'package:dio/dio.dart';

/// خطأ مقروء، بنلف فيه كل مشاكل الشبكة عشان الشاشات متعرفش حاجة عن dio.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

/// هنا بنعالج DioException: بنفرق بين مفيش نت، والوقت خلص، والسيرفر رجع خطأ.
ApiException mapDioException(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const ApiException('السيرفر اتأخر في الرد. جرب تاني بعد شوية.');
    case DioExceptionType.connectionError:
      return const ApiException('مفيش اتصال بالإنترنت. اتأكد من الشبكة وجرب تاني.');
    case DioExceptionType.badCertificate:
      return const ApiException('الاتصال مش آمن. جرب شبكة تانية.');
    case DioExceptionType.cancel:
      return const ApiException('الطلب اتلغى.');
    case DioExceptionType.badResponse:
      final int? status = error.response?.statusCode;
      if (status == 404) {
        return const ApiException('مفيش نتايج للطلب ده.');
      }
      if (status != null && status >= 500) {
        return ApiException(
          'السيرفر فيه مشكلة دلوقتي (كود $status). جرب تاني بعد شوية.',
          statusCode: status,
        );
      }
      if (status == 401 || status == 403) {
        return ApiException(
          'مش مسموح نعمل الطلب ده (كود $status).',
          statusCode: status,
        );
      }
      return ApiException(
        'الطلب رجع بخطأ (كود ${status ?? 'غير معروف'}).',
        statusCode: status,
      );
    case DioExceptionType.unknown:
      return const ApiException('حصل خطأ في الاتصال. جرب تاني.');
  }
}
