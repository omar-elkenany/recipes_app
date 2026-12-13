import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/utils/error_messages.dart';
import 'state_views.dart';

/// ويدجت واحد بيتعامل مع حالات AsyncValue التلاتة:
/// تحميل، خطأ (مع retry)، ومفيش داتا (empty)، وبعدين يعرض الداتا.
///
/// كده كل شاشة مش بتعيد نفس الـif/else.
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    super.key,
    required this.value,
    required this.builder,
    required this.onRetry,
    this.isEmptyCheck,
    this.emptyBuilder,
    this.loadingLabel,
  });

  final AsyncValue<T> value;
  final Widget Function(BuildContext context, T data) builder;
  final VoidCallback onRetry;
  final bool Function(T data)? isEmptyCheck;
  final WidgetBuilder? emptyBuilder;
  final String? loadingLabel;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (value.hasError) {
      return Center(
        key: const ValueKey<String>('error'),
        child: SingleChildScrollView(
          child: ErrorView(
            message: describeError(value.error!),
            onRetry: onRetry,
          ),
        ),
      );
    }

    final T? data = value.value;
    if (data == null) {
      return Center(
        key: const ValueKey<String>('loading'),
        child: SingleChildScrollView(
          child: LoadingView(label: loadingLabel ?? 'بنجهز الوصفات...'),
        ),
      );
    }

    if (isEmptyCheck?.call(data) ?? false) {
      return Center(
        key: const ValueKey<String>('empty'),
        child: SingleChildScrollView(
          child: emptyBuilder?.call(context) ??
              const EmptyView(
                title: 'مفيش حاجة هنا',
                message: 'جرب تدور على حاجة تانية.',
              ),
        ),
      );
    }

    return KeyedSubtree(
      key: const ValueKey<String>('data'),
      child: builder(context, data),
    );
  }
}
