import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';

/// Atkinson Hyperlegible Next: a typeface designed for readers with low
/// vision, bundled so it works offline.
const appFontFamily = 'AtkinsonHyperlegibleNext';

/// Seed used when the phone cannot give us its wallpaper colours.
const fallbackSeed = elderTeal;

/// A full Material 3 scheme seeded from the wallpaper colour when the phone
/// offers one (Android 12+), or from the app's teal otherwise.
ColorScheme schemeFrom(Color? wallpaperColor, Brightness brightness) =>
    ColorScheme.fromSeed(
      seedColor: wallpaperColor ?? fallbackSeed,
      brightness: brightness,
    );

/// The variable font needs its weight axis set explicitly.
TextStyle _withWeightAxis(TextStyle style) {
  final weight = style.fontWeight ?? FontWeight.w400;
  return style.copyWith(
    fontFamily: appFontFamily,
    fontVariations: [FontVariation.weight(weight.value.toDouble())],
  );
}

TextTheme _textTheme(TextTheme base) {
  // Bigger than Material defaults: this launcher is for people who need
  // large, clear text.
  TextStyle size(
    TextStyle? s,
    double fontSize,
    FontWeight weight, {
    double? height,
  }) => _withWeightAxis(
    (s ?? const TextStyle()).copyWith(
      fontSize: fontSize,
      fontWeight: weight,
      height: height,
      letterSpacing: 0,
    ),
  );

  return base.copyWith(
    displayLarge: size(base.displayLarge, 88, FontWeight.w700, height: 1),
    displayMedium: size(base.displayMedium, 64, FontWeight.w700, height: 1),
    displaySmall: size(base.displaySmall, 48, FontWeight.w700),
    headlineLarge: size(base.headlineLarge, 36, FontWeight.w700),
    headlineMedium: size(base.headlineMedium, 32, FontWeight.w700),
    headlineSmall: size(base.headlineSmall, 28, FontWeight.w600),
    titleLarge: size(base.titleLarge, 26, FontWeight.w700),
    titleMedium: size(base.titleMedium, 22, FontWeight.w600),
    titleSmall: size(base.titleSmall, 20, FontWeight.w600),
    bodyLarge: size(base.bodyLarge, 22, FontWeight.w400),
    bodyMedium: size(base.bodyMedium, 20, FontWeight.w400),
    bodySmall: size(base.bodySmall, 18, FontWeight.w400),
    labelLarge: size(base.labelLarge, 22, FontWeight.w700),
    labelMedium: size(base.labelMedium, 18, FontWeight.w600),
    labelSmall: size(base.labelSmall, 16, FontWeight.w600),
  );
}

ThemeData buildTheme(ColorScheme scheme) {
  final base = ThemeData(useMaterial3: true, colorScheme: scheme);
  final text = _textTheme(
    base.textTheme,
  ).apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);
  const pill = StadiumBorder();
  const bigButtonPadding = EdgeInsets.symmetric(horizontal: 28, vertical: 20);

  return base.copyWith(
    textTheme: text,
    scaffoldBackgroundColor: scheme.surface,
    splashFactory: InkSparkle.splashFactory,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: text.headlineMedium,
      systemOverlayStyle: systemBarsFor(scheme),
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerHigh,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: pill,
        padding: bigButtonPadding,
        minimumSize: const Size(64, 72),
        textStyle: text.labelLarge,
        iconSize: 30,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: pill,
        padding: bigButtonPadding,
        minimumSize: const Size(64, 72),
        textStyle: text.labelLarge,
        iconSize: 30,
        elevation: 0,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: pill,
        padding: bigButtonPadding,
        minimumSize: const Size(64, 72),
        textStyle: text.labelLarge,
        iconSize: 30,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: pill,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        textStyle: text.labelLarge,
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        iconSize: 32,
        padding: const EdgeInsets.all(14),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
      titleTextStyle: text.headlineSmall,
      contentTextStyle: text.bodyLarge,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
      ),
    ),
    listTileTheme: ListTileThemeData(
      titleTextStyle: text.titleLarge,
      subtitleTextStyle: text.bodyMedium?.copyWith(
        color: scheme.onSurfaceVariant,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      minVerticalPadding: 12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      visualDensity: const VisualDensity(horizontal: 2, vertical: 2),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        textStyle: text.titleMedium,
        padding: const EdgeInsets.symmetric(vertical: 18),
        minimumSize: const Size(0, 64),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant,
      thickness: 1,
      space: 1,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: scheme.primary,
      linearTrackColor: scheme.surfaceContainerHighest,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
      },
    ),
  );
}

/// Transparent status and navigation bars so the app draws edge to edge.
SystemUiOverlayStyle systemBarsFor(ColorScheme scheme) {
  final dark = scheme.brightness == Brightness.dark;
  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarContrastEnforced: false,
    statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
    statusBarBrightness: dark ? Brightness.dark : Brightness.light,
    systemNavigationBarIconBrightness: dark
        ? Brightness.light
        : Brightness.dark,
  );
}

/// Shapes and sizes shared by the screens.
class Values {
  static const double dividerThickness = 1;
  static const double fabSafeBottomPadding = 45;
  static const double screenPadding = 16;
  static const double cardRadius = 32;
  static const double favIconSize = 80;
}

/// Text styles used outside the [TextTheme]. They inherit colours from the
/// theme, so they work in light and dark mode.
class TextStyles {
  static final cardTitle = _withWeightAxis(
    const TextStyle(fontSize: 26, fontWeight: FontWeight.w700, height: 1.1),
  );
  static final listTitle = _withWeightAxis(
    const TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
  );
  static final favTitle = _withWeightAxis(
    const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, height: 1.1),
  );
  static final favSubtitle = _withWeightAxis(
    const TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
  );
  static final infoMessage = _withWeightAxis(
    const TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
  );
  static final dialogTitle = _withWeightAxis(
    const TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
  );
  static final dialogSubtitle = _withWeightAxis(
    const TextStyle(fontSize: 22, fontWeight: FontWeight.w400),
  );
  static final dialogAction = _withWeightAxis(
    const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
  );
}
