import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';
import '../models/meal_summary.dart';
import '../providers/auth_controller.dart';
import '../providers/meals_controller.dart';
import '../router/app_routes.dart';
import '../widgets/area_filter_bar.dart';
import '../widgets/async_value_view.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/language_toggle_button.dart';
import '../widgets/meal_grid.dart';
import '../widgets/search_field.dart';
import '../widgets/state_views.dart';
import '../widgets/theme_toggle_button.dart';

/// الشاشة الرئيسية: بحث + أقسام + شبكة الوصفات.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  /// بنعرض 12 وصفة في المرة، ولما المستخدم ينزل لتحت بنزود 12 كمان.
  static const int _pageSize = 12;

  final ScrollController _scrollController = ScrollController();

  String? _selectedCategory;
  String? _selectedArea;
  int _visibleCount = _pageSize;
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final ScrollPosition position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 240) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    if (_isLoadingMore) return;

    final List<MealSummary> all =
        ref.read(mealsControllerProvider).value ?? const <MealSummary>[];
    if (_visibleCount >= all.length) return;

    setState(() => _isLoadingMore = true);

    // وقفة قصيرة عشان المستخدم يشوف مؤشر التحميل تحت.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;

    setState(() {
      _visibleCount += _pageSize;
      _isLoadingMore = false;
    });
  }

  Future<void> _runSearch(String value) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _selectedCategory = null;
      _selectedArea = null;
      _visibleCount = _pageSize;
      _isLoadingMore = false;
    });
    await ref.read(mealsControllerProvider.notifier).search(value);
  }

  Future<void> _selectCategory(String? category) async {
    setState(() {
      _selectedCategory = category;
      _selectedArea = null;
      _visibleCount = _pageSize;
      _isLoadingMore = false;
    });
    await ref.read(mealsControllerProvider.notifier).selectCategory(category);
  }

  /// اختيار مطبخ (زي مصر) بيستخدم area في الـAPI.
  Future<void> _selectArea(String? area) async {
    setState(() {
      _selectedArea = area;
      _selectedCategory = null;
      _visibleCount = _pageSize;
      _isLoadingMore = false;
    });
    await ref.read(mealsControllerProvider.notifier).selectArea(area);
  }

  Future<void> _resetFilters() async {
    setState(() {
      _selectedCategory = null;
      _selectedArea = null;
      _visibleCount = _pageSize;
    });
    await ref.read(mealsControllerProvider.notifier).search('');
  }

  void _openDetails(MealSummary meal) {
    // تمرير داتا: الـid في المسار، والوصفة نفسها في extra عشان الصورة تظهر فورًا.
    context.pushNamed(
      AppRoutes.mealDetailsName,
      pathParameters: <String, String>{'id': meal.id},
      extra: meal,
    );
  }

  Future<void> _signOut() async {
    await ref.read(authControllerProvider.notifier).signOut();
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<MealSummary>> meals =
        ref.watch(mealsControllerProvider);
    final String? email = ref.watch(authControllerProvider).email;
    final AppStrings s = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.appName),
        actions: <Widget>[
          const LanguageToggleButton(),
          const ThemeToggleButton(),
          IconButton(
            tooltip: s.favoritesTooltip,
            onPressed: () => context.pushNamed(AppRoutes.favoritesName),
            icon: const Icon(Icons.favorite_rounded),
          ),
          PopupMenuButton<String>(
            tooltip: s.accountTooltip,
            onSelected: (String value) {
              if (value == 'logout') _signOut();
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                enabled: false,
                child: Text(email ?? s.userFallback),
              ),
              const PopupMenuDivider(),
              PopupMenuItem<String>(
                value: 'logout',
                child: Text(s.signOut),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: SearchField(onSubmitted: _runSearch),
            ),
            AreaFilterBar(
              selectedArea: _selectedArea,
              onSelected: _selectArea,
            ),
            CategoryFilterBar(
              selectedCategory: _selectedCategory,
              onSelected: _selectCategory,
            ),
            const SizedBox(height: 10),
            Expanded(child: _buildMeals(meals)),
          ],
        ),
      ),
    );
  }

  Widget _buildMeals(AsyncValue<List<MealSummary>> meals) {
    return AsyncValueView<List<MealSummary>>(
      value: meals,
      onRetry: () => ref.read(mealsControllerProvider.notifier).retry(),
      isEmptyCheck: (List<MealSummary> data) => data.isEmpty,
      emptyBuilder: (BuildContext context) {
        final AppStrings s = AppStrings.of(context);
        return EmptyView(
          title: s.noResultsTitle,
          message: s.noResultsMessage,
          actionLabel: s.resetFilters,
          onAction: _resetFilters,
        );
      },
      builder: (BuildContext context, List<MealSummary> data) {
        final List<MealSummary> visible = data.take(_visibleCount).toList();
        return RefreshIndicator(
          onRefresh: () => ref.read(mealsControllerProvider.notifier).retry(),
          child: MealGrid(
            meals: visible,
            controller: _scrollController,
            trailingLoader: _isLoadingMore,
            onMealTap: _openDetails,
          ),
        );
      },
    );
  }
}
