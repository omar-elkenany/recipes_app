import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';

import '../models/meal_summary.dart';
import '../providers/auth_controller.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/meal_details_screen.dart';
import 'app_routes.dart';

/// الراوتر: كل المسارات، والـguard اللي بيمنع الدخول قبل تسجيل الدخول.
final Provider<GoRouter> routerProvider = Provider<GoRouter>((ref) {
  // الـrouter بيفهم "الحالة اتغيرت" من Listenable،
  // فبنلف حالة تسجيل الدخول في ValueNotifier.
  final ValueNotifier<bool> authListenable =
      ValueNotifier<bool>(ref.read(authControllerProvider).isLoggedIn);

  ref.listen<AuthState>(authControllerProvider, (AuthState? previous, AuthState next) {
    authListenable.value = next.isLoggedIn;
  });

  final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: authListenable,
    // redirect بيتنادى مع كل تنقل: هنا الـroute guard.
    redirect: (BuildContext context, GoRouterState state) {
      final bool isLoggedIn = ref.read(authControllerProvider).isLoggedIn;
      final bool isGoingToLogin = state.matchedLocation == AppRoutes.login;

      if (!isLoggedIn && !isGoingToLogin) return AppRoutes.login;
      if (isLoggedIn && isGoingToLogin) return AppRoutes.home;
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.loginName,
        builder: (BuildContext context, GoRouterState state) =>
            const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        name: AppRoutes.homeName,
        builder: (BuildContext context, GoRouterState state) =>
            const HomeScreen(),
        routes: <RouteBase>[
          GoRoute(
            path: AppRoutes.mealDetails,
            name: AppRoutes.mealDetailsName,
            builder: (BuildContext context, GoRouterState state) {
              // تمرير داتا: الـid من المسار، والوصفة نفسها من extra.
              final String id = state.pathParameters['id'] ?? '';
              final Object? extra = state.extra;
              return MealDetailsScreen(
                mealId: id,
                preview: extra is MealSummary ? extra : null,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.favorites,
        name: AppRoutes.favoritesName,
        builder: (BuildContext context, GoRouterState state) =>
            const FavoritesScreen(),
      ),
    ],
    errorBuilder: (BuildContext context, GoRouterState state) => Scaffold(
      body: Center(
        child: Text('${AppStrings.of(context).notFoundPage}: ${state.uri}'),
      ),
    ),
  );

  ref.onDispose(() {
    router.dispose();
    authListenable.dispose();
  });

  return router;
});
