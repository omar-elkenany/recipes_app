/// أسماء ومسارات الشاشات في مكان واحد، عشان مفيش نصوص مكتوبة باليد في كل مكان.
class AppRoutes {
  const AppRoutes._();

  static const String login = '/login';
  static const String home = '/home';
  static const String favorites = '/favorites';

  /// المسار ده متعرّف جوه /home، فالوصفة بتبقى `/home/meal/<id>`.
  static const String mealDetails = 'meal/:id';

  static const String loginName = 'login';
  static const String homeName = 'home';
  static const String favoritesName = 'favorites';
  static const String mealDetailsName = 'meal-details';
}
