import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/meal_summary.dart';
import '../services/meal_api_service.dart';
import 'app_providers.dart';

/// بيتحكم في قايمة الوصفات اللي بتتعرض في الشاشة الرئيسية.
///
/// فيه البحث والفلترة بالقسم، وبيعيد التحميل لما المستخدم يدوس "جرب تاني".
class MealsController extends AsyncNotifier<List<MealSummary>> {
  String _query = '';
  String? _category;

  @override
  Future<List<MealSummary>> build() {
    // بنشترك في الـservice عشان لو الـdio اتغير نعيد التحميل.
    ref.watch(mealApiServiceProvider);
    return _fetch();
  }

  Future<void> search(String value) async {
    _query = value.trim();
    _category = null;
    await _reload();
  }

  Future<void> selectCategory(String? category) async {
    _category = category;
    _query = '';
    await _reload();
  }

  Future<void> retry() => _reload();

  Future<List<MealSummary>> _fetch() {
    final MealApiService api = ref.read(mealApiServiceProvider);
    final String? category = _category;
    if (category != null && category.isNotEmpty) {
      return api.getMealsByCategory(category);
    }
    return api.searchMeals(_query);
  }

  /// بنحول الحالة لـloading الأول، وبعدين AsyncValue.guard
  /// بيشيل الطلب ويحط النتيجة أو الخطأ في الـstate لوحده.
  Future<void> _reload() async {
    state = const AsyncValue<List<MealSummary>>.loading();
    state = await AsyncValue.guard<List<MealSummary>>(_fetch);
  }
}

final AsyncNotifierProvider<MealsController, List<MealSummary>>
    mealsControllerProvider =
    AsyncNotifierProvider<MealsController, List<MealSummary>>(
  MealsController.new,
);
