/// كل الأرقام والنصوص الثابتة في مكان واحد، عشان لو احتجت تغيرها تغيرها مرة واحدة.
class AppConstants {
  const AppConstants._();

  static const String appName = 'مطبخي';

  /// الـbase url بتاع TheMealDB. المفتاح "1" هو مفتاح تجريبي مجاني
  /// ومش محتاج تسجيل ولا كارت بنك.
  static const String apiBaseUrl = 'https://www.themealdb.com/api/json/v1/';
  static const String apiKey = '1';

  static const String sessionKey = 'is_logged_in';
  static const String userEmailKey = 'user_email';
  static const String favoritesKey = 'favorite_meal_ids';
  static const String darkModeKey = 'dark_mode';
  static const String languageKey = 'app_language';

  static const String logoAsset = 'assets/images/app_logo.png';
  static const String emptyStateAsset = 'assets/images/empty_state.png';
}
