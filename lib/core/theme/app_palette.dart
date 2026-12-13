import 'package:material_ui/material_ui.dart';

/// ألوان زيادة مش موجودة في ColorScheme الافتراضي.
///
/// بنستخدم ThemeExtension عشان حتى الألوان دي تفضل جزء من الثيم،
/// ومحدش يكتب Color(0xFF...) جوه ويدجت.
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.imagePlaceholder,
    required this.star,
    required this.softSurface,
  });

  final Color imagePlaceholder;
  final Color star;
  final Color softSurface;

  static const AppPalette light = AppPalette(
    imagePlaceholder: Color(0xFFF1E7E1),
    star: Color(0xFFF2A104),
    softSurface: Color(0xFFFDF6F2),
  );

  static const AppPalette dark = AppPalette(
    imagePlaceholder: Color(0xFF2C2622),
    star: Color(0xFFFFC14D),
    softSurface: Color(0xFF221E1B),
  );

  /// بترجع الباليت من الثيم، ولو الثيم لسه مش حاططها بترجع الافتراضي.
  static AppPalette of(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.extension<AppPalette>() ??
        (theme.brightness == Brightness.dark ? dark : light);
  }

  @override
  AppPalette copyWith({
    Color? imagePlaceholder,
    Color? star,
    Color? softSurface,
  }) {
    return AppPalette(
      imagePlaceholder: imagePlaceholder ?? this.imagePlaceholder,
      star: star ?? this.star,
      softSurface: softSurface ?? this.softSurface,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      imagePlaceholder:
          Color.lerp(imagePlaceholder, other.imagePlaceholder, t) ??
              imagePlaceholder,
      star: Color.lerp(star, other.star, t) ?? star,
      softSurface: Color.lerp(softSurface, other.softSurface, t) ?? softSurface,
    );
  }
}
