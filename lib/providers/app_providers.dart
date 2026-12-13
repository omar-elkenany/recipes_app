import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/network/dio_client.dart';
import '../services/local_storage_service.dart';
import '../services/meal_api_service.dart';

/// الـSharedPreferences بتيجي من main() لأن تحميلها async،
/// فبنعمل override للـprovider ده هناك.
final Provider<SharedPreferences> sharedPreferencesProvider =
    Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider لازم يتعمله override في main()',
  ),
);

final Provider<LocalStorageService> localStorageProvider =
    Provider<LocalStorageService>(
  (ref) => LocalStorageService(ref.watch(sharedPreferencesProvider)),
);

final Provider<Dio> dioProvider = Provider<Dio>((ref) {
  final Dio dio = createDio();
  ref.onDispose(dio.close);
  return dio;
});

final Provider<MealApiService> mealApiServiceProvider =
    Provider<MealApiService>(
  (ref) => MealApiService(dio: ref.watch(dioProvider)),
);
