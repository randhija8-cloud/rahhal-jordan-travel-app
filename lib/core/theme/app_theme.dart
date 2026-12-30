import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.terracotta,
      brightness: brightness,
    ).copyWith(
      primary: AppColors.terracotta,
      surface: dark ? AppColors.night : AppColors.sand,
    );

    return ThemeData(
      useMaterial3: true,
      // Cairo covers Latin; CairoArabic fills in the Arabic glyphs.
      fontFamily: 'Cairo',
      fontFamilyFallback: const ['CairoArabic'],
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? AppColors.night : AppColors.sand,
      splashFactory: InkRipple.splashFactory,
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: dark ? AppColors.sand : AppColors.ink,
        contentTextStyle: TextStyle(
          color: dark ? AppColors.ink : Colors.white,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.1.w)),
      ),
    );
  }
}

/// Shared design tokens so spacing, corners and shadows stay consistent.
/// They are getters because the values scale with the screen (sizer).
class AppRadius {
  AppRadius._();

  static double get sm => 3.1.w;
  static double get md => 4.6.w;
  static double get lg => 6.2.w;
  static double get xl => 8.2.w;
}

class AppSpace {
  AppSpace._();

  static double get xs => 1.5.w;
  static double get sm => 2.6.w;
  static double get md => 4.1.w;
  static double get lg => 6.2.w;
  static double get xl => 8.2.w;

  /// Horizontal padding of every page.
  static double get page => 6.2.w;

  /// Room left at the bottom of scrolling pages for the floating nav bar.
  static double get navClearance => 30.7.w;
}

class AppShadows {
  AppShadows._();

  static List<BoxShadow> soft(bool dark) => [
        BoxShadow(
          color: Colors.black.withValues(alpha: dark ? 0.35 : 0.08),
          blurRadius: 6.2.w,
          offset: Offset(0, 2.6.w),
        ),
      ];
}

/// Shortcuts so views stay free of repeated theme lookups.
extension ThemeX on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get cardSurface => isDark ? AppColors.nightSurface : Colors.white;
  Color get textPrimary => isDark ? Colors.white : AppColors.ink;
  Color get textMuted => isDark ? Colors.white60 : AppColors.muted;
  Color get hairline =>
      isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.sandDeep;

  TextStyle get h1 => TextStyle(
        fontSize: 24.6.sp,
        fontWeight: FontWeight.w800,
        height: 1.08,
        letterSpacing: -1,
        color: textPrimary,
      );

  TextStyle get h2 => TextStyle(
        fontSize: 15.4.sp,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
        color: textPrimary,
      );

  TextStyle get title => TextStyle(
        fontSize: 12.3.sp,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      );

  TextStyle get body => TextStyle(
        fontSize: 10.8.sp,
        height: 1.55,
        color: textMuted,
      );

  TextStyle get caption => TextStyle(
        fontSize: 9.2.sp,
        fontWeight: FontWeight.w600,
        color: textMuted,
      );
}
