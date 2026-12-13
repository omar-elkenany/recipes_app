import 'package:material_ui/material_ui.dart';

import '../core/theme/app_palette.dart';

/// صورة الوصفة من النت، ومعاها 3 حالات:
/// لسه بتحمل، جاهزة، أو فشلت (بنعرض بديل محلي بدل ما الصورة تبقى فاضية).
class MealNetworkImage extends StatelessWidget {
  const MealNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
  });

  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return const _ImageFallback();

    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (
        BuildContext context,
        Widget child,
        ImageChunkEvent? progress,
      ) {
        if (progress == null) return child;
        return const _ImagePlaceholder(showSpinner: true);
      },
      errorBuilder: (
        BuildContext context,
        Object error,
        StackTrace? stackTrace,
      ) =>
          const _ImageFallback(),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({this.showSpinner = false});

  final bool showSpinner;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppPalette.of(context);
    return ColoredBox(
      color: palette.imagePlaceholder,
      child: Center(
        child: showSpinner
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2.4),
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ColoredBox(
      color: AppPalette.of(context).imagePlaceholder,
      child: Center(
        child: Icon(
          Icons.restaurant_menu_rounded,
          size: 36,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
