import 'package:material_ui/material_ui.dart';

/// كل النصوص اللي بتظهر للمستخدم، عربي وإنجليزي في مكان واحد.
///
/// الويدجت بتاخد النص من [AppStrings.of] عن طريق [BuildContext]،
/// فلما اللغة تتغير التطبيق بيتبني من جديد والنصوص بتتبدل لوحدها.
class AppStrings {
  const AppStrings(this.locale);

  final Locale locale;

  bool get isArabic => locale.languageCode == 'ar';

  static const List<Locale> supportedLocales = <Locale>[Locale('ar'), Locale('en')];

  static const LocalizationsDelegate<AppStrings> delegate = _AppStringsDelegate();

  static AppStrings of(BuildContext context) {
    return Localizations.of<AppStrings>(context, AppStrings) ??
        const AppStrings(Locale('ar'));
  }

  String _t(String ar, String en) => isArabic ? ar : en;

  // عام
  String get appName => _t('مطبخي', 'Matbakhi');
  String get languageTooltip => _t('English', 'العربية');
  String get darkModeOn => _t('الوضع النهاري', 'Light mode');
  String get darkModeOff => _t('الوضع الليلي', 'Dark mode');
  String get favoritesTooltip => _t('المفضلة', 'Favorites');
  String get accountTooltip => _t('حسابي', 'My account');
  String get userFallback => _t('مستخدم', 'User');
  String get signOut => _t('تسجيل خروج', 'Sign out');
  String get retry => _t('جرب تاني', 'Try again');
  String get errorTitle => _t('حصلت مشكلة', 'Something went wrong');

  // تسجيل الدخول
  String get loginSubtitle =>
      _t('سجل دخولك عشان تشوف الوصفات وتحفظ اللي يعجبك', 'Sign in to browse recipes and save the ones you like');
  String get emailLabel => _t('الإيميل', 'Email');
  String get emailHint => 'example@mail.com';
  String get passwordLabel => _t('الباسورد', 'Password');
  String get passwordHint => _t('٦ حروف على الأقل', 'At least 6 characters');
  String get showPassword => _t('إظهار', 'Show');
  String get hidePassword => _t('إخفاء', 'Hide');
  String get loginButton => _t('دخول', 'Sign in');
  String get loginDemoNote => _t(
        'مفيش تسجيل حقيقي هنا: أي إيميل شكله صح وأي باسورد ٦ حروف أو أكتر هيشتغل.',
        'This is a demo sign-in: any valid-looking email and any password of 6+ characters works.',
      );

  // البحث والفلترة
  String get searchHint => _t('دور على وصفة... زي chicken أو pasta', 'Search a recipe... try chicken or pasta');
  String get searchTooltip => _t('بحث', 'Search');
  String get allCategories => _t('الكل', 'All');
  String get allCuisines => _t('كل المطابخ', 'All cuisines');
  String get egyptianCuisine => _t('مصري', 'Egyptian');
  String get egyptianCuisineTitle => _t('المطبخ المصري', 'Egyptian kitchen');

  // حالات الشاشة
  String get loadingMeals => _t('بنجهز الوصفات...', 'Loading recipes...');
  String get loadingDetails => _t('بنجيب تفاصيل الوصفة...', 'Loading recipe details...');
  String get loadingFavorites => _t('بنجيب المفضلة...', 'Loading favorites...');
  String get emptyTitle => _t('مفيش حاجة هنا', 'Nothing here yet');
  String get emptyMessage => _t('جرب تدور على حاجة تانية.', 'Try searching for something else.');
  String get noResultsTitle => _t('مفيش نتايج', 'No results');
  String get noResultsMessage =>
      _t('مفيش وصفات بالاسم ده. جرب كلمة تانية أو اختار قسم من فوق.',
          'No recipes with that name. Try another word or pick a category above.');
  String get resetFilters => _t('رجّع كل الوصفات', 'Show all recipes');
  String get notFoundPage => _t('الصفحة مش موجودة', 'Page not found');

  // المفضلة
  String get favoritesTitle => _t('المفضلة', 'Favorites');
  String get favoritesEmptyTitle => _t('لسه مفيش مفضلة', 'No favorites yet');
  String get favoritesEmptyMessage => _t(
        'دوس على القلب في أي وصفة، وهتلاقيها هنا حتى بعد ما تقفل التطبيق.',
        'Tap the heart on any recipe and it will be here even after you close the app.',
      );
  String get favoritesEmptyAction => _t('اختار وصفات', 'Browse recipes');
  String get addToFavorites => _t('ضيف للمفضلة', 'Add to favorites');
  String get removeFromFavorites => _t('شيل من المفضلة', 'Remove from favorites');

  // التفاصيل
  String get ingredientsTitle => _t('المقادير', 'Ingredients');
  String get stepsTitle => _t('طريقة التحضير', 'Steps');
  String ingredientsCount(int count) => _t('عدد المكوّنات: $count', 'Ingredients: $count');

  // التحقق من الفورم
  String get emailRequired => _t('اكتب الإيميل الأول', 'Enter your email first');
  String get emailInvalid =>
      _t('الإيميل مش صحيح، لازم يكون فيه @ وبعده نقطة', 'That email does not look right: it needs an @ and a dot after it');
  String get passwordRequired => _t('اكتب الباسورد', 'Enter your password');
  String get passwordTooShort =>
      _t('الباسورد لازم ٦ حروف على الأقل', 'Password must be at least 6 characters');
  String get fieldRequired => _t('الحقل ده مطلوب', 'This field is required');

  // أخطاء الشبكة
  String get errorTimeout =>
      _t('السيرفر اتأخر في الرد. جرب تاني بعد شوية.', 'The server took too long to answer. Try again in a moment.');
  String get errorOffline =>
      _t('مفيش اتصال بالإنترنت. اتأكد من الشبكة وجرب تاني.', 'No internet connection. Check your network and try again.');
  String get errorInsecure => _t('الاتصال مش آمن. جرب شبكة تانية.', 'The connection is not secure. Try another network.');
  String get errorCancelled => _t('الطلب اتلغى.', 'The request was cancelled.');
  String get errorNotFound => _t('مفيش نتايج للطلب ده.', 'Nothing was found for that request.');
  String errorServer(int? status) =>
      _t('السيرفر فيه مشكلة دلوقتي (كود ${status ?? 'غير معروف'}). جرب تاني بعد شوية.',
          'The server is having a problem (code ${status ?? 'unknown'}). Try again in a moment.');
  String errorForbidden(int? status) =>
      _t('مش مسموح نعمل الطلب ده (كود ${status ?? 'غير معروف'}).',
          'That request is not allowed (code ${status ?? 'unknown'}).');
  String errorHttp(int? status) =>
      _t('الطلب رجع بخطأ (كود ${status ?? 'غير معروف'}).', 'The request failed (code ${status ?? 'unknown'}).');
  String get errorUnknown => _t('حصل خطأ في الاتصال. جرب تاني.', 'Something went wrong with the connection. Try again.');
  String get errorMalformed =>
      _t('رد السيرفر مش بالشكل المتوقع.', 'The server response was not in the expected shape.');
  String get errorMealMissing => _t('مش لاقيين الوصفة دي، يمكن اتشالت من الموقع.', 'We could not find that recipe; it may have been removed.');
  String get errorUnexpected => _t('حصل خطأ غير متوقع. جرب تاني.', 'Something unexpected happened. Try again.');
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'ar' || locale.languageCode == 'en';

  @override
  Future<AppStrings> load(Locale locale) async => AppStrings(locale);

  @override
  bool shouldReload(_AppStringsDelegate old) => false;
}
