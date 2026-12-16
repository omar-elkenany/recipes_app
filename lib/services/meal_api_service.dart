import 'dart:convert';

import 'package:dio/dio.dart';

import '../core/constants/app_constants.dart';
import '../core/network/api_exception.dart';
import '../models/meal_category.dart';
import '../models/meal_details.dart';
import '../models/meal_summary.dart';

/// الكلاس المسؤول عن الكلام مع TheMealDB.
///
/// الويدجت عمرها ما بتنادي dio بنفسها: بتقول للكلاس ده عايزة إيه،
/// والكلاس هو اللي بيعمل الطلب ويرجع موديلات جاهزة.
class MealApiService {
  const MealApiService({required this.dio});

  final Dio dio;

  Future<List<MealSummary>> searchMeals(String query) async {
    final Map<String, dynamic> body = await _getJson(
      'search.php',
      query: <String, dynamic>{'s': query},
    );
    return _readMealList(body);
  }

  /// وصفات مطبخ معين، زي Egypt. TheMealDB بتدعم الفلترة دي عن طريق
  /// filter.php?a=<area>، والمناطق زي Egyptian و Moroccan و Turkish.
  Future<List<MealSummary>> getMealsByArea(String area) async {
    final Map<String, dynamic> body = await _getJson(
      'filter.php',
      query: <String, dynamic>{'a': area},
    );
    return _readMealList(body);
  }

  Future<List<MealSummary>> getMealsByCategory(String category) async {
    final Map<String, dynamic> body = await _getJson(
      'filter.php',
      query: <String, dynamic>{'c': category},
    );
    return _readMealList(body);
  }

  Future<MealDetails> getMealDetails(String id) async {
    final Map<String, dynamic> body = await _getJson(
      'lookup.php',
      query: <String, dynamic>{'i': id},
    );
    final Map<String, dynamic>? meal = _firstMeal(body);
    if (meal == null) {
      throw const ApiException(ApiErrorCode.mealMissing);
    }
    return MealDetails.fromJson(meal);
  }

  Future<MealSummary> getMealSummary(String id) async {
    final Map<String, dynamic> body = await _getJson(
      'lookup.php',
      query: <String, dynamic>{'i': id},
    );
    final Map<String, dynamic>? meal = _firstMeal(body);
    if (meal == null) {
      throw const ApiException(ApiErrorCode.mealMissing);
    }
    return MealSummary.fromJson(meal);
  }

  Future<List<MealSummary>> getMealsByIds(List<String> ids) async {
    return Future.wait(ids.map(getMealSummary));
  }

  Future<List<MealCategory>> getCategories() async {
    final Map<String, dynamic> body = await _getJson('categories.php');
    final List<dynamic>? items = body['categories'] as List<dynamic>?;
    if (items == null) return const <MealCategory>[];
    return items
        .whereType<Map<String, dynamic>>()
        .map(MealCategory.fromJson)
        .toList();
  }

  /// كل الطلبات بتعدي من هنا: بنستقبل الرد وبنحول أخطاء dio لـApiException.
  Future<Map<String, dynamic>> _getJson(
    String endpoint, {
    Map<String, dynamic>? query,
  }) async {
    try {
      final Response<dynamic> response = await dio.get<dynamic>(
        '${AppConstants.apiKey}/$endpoint',
        queryParameters: query,
      );

      final dynamic data = response.data;
      if (data is Map<String, dynamic>) return data;
      if (data is String && data.isNotEmpty) {
        final dynamic decoded = jsonDecode(data);
        if (decoded is Map<String, dynamic>) return decoded;
      }
      throw const ApiException(ApiErrorCode.malformed);
    } on DioException catch (error) {
      throw mapDioException(error);
    }
  }

  List<MealSummary> _readMealList(Map<String, dynamic> body) {
    final List<dynamic>? items = body['meals'] as List<dynamic>?;
    if (items == null) return const <MealSummary>[];
    return items
        .whereType<Map<String, dynamic>>()
        .map(MealSummary.fromJson)
        .toList();
  }

  Map<String, dynamic>? _firstMeal(Map<String, dynamic> body) {
    final List<dynamic>? items = body['meals'] as List<dynamic>?;
    if (items == null || items.isEmpty) return null;
    final dynamic first = items.first;
    return first is Map<String, dynamic> ? first : null;
  }
}
