import 'package:flutter/material.dart';
import 'app_styles.dart';

class ThemeManager {
  static bool _isDarkMode = false;

  static bool get isDarkMode => _isDarkMode;

  static void toggleTheme() {
    _isDarkMode = !_isDarkMode;
  }

  static void setTheme(bool isDark) {
    _isDarkMode = isDark;
  }

  // Theme-aware colors
  static Color get backgroundColor =>
      _isDarkMode ? AppDarkColors.background : AppColors.background;
  static Color get surfaceColor =>
      _isDarkMode ? AppDarkColors.surface : AppColors.surface;
  static Color get whiteColor =>
      _isDarkMode ? AppDarkColors.white : AppColors.white;
  static Color get textPrimaryColor =>
      _isDarkMode ? AppDarkColors.textPrimary : AppColors.textPrimary;
  static Color get textSecondaryColor =>
      _isDarkMode ? AppDarkColors.textSecondary : AppColors.textSecondary;
  static Color get textLightColor =>
      _isDarkMode ? AppDarkColors.textLight : AppColors.textLight;
  static Color get cardBackgroundColor =>
      _isDarkMode ? AppDarkColors.cardBackground : AppColors.white;

  // Theme-aware text styles
  static TextStyle get headlineLarge => _isDarkMode
      ? AppDarkTextStyles.headlineLarge
      : AppTextStyles.headlineLarge;
  static TextStyle get headlineMedium => _isDarkMode
      ? AppDarkTextStyles.headlineMedium
      : AppTextStyles.headlineMedium;
  static TextStyle get headlineSmall => _isDarkMode
      ? AppDarkTextStyles.headlineSmall
      : AppTextStyles.headlineSmall;
  static TextStyle get bodyLarge =>
      _isDarkMode ? AppDarkTextStyles.bodyLarge : AppTextStyles.bodyLarge;
  static TextStyle get bodyMedium =>
      _isDarkMode ? AppDarkTextStyles.bodyMedium : AppTextStyles.bodyMedium;
  static TextStyle get bodySmall =>
      _isDarkMode ? AppDarkTextStyles.bodySmall : AppTextStyles.bodySmall;
  static TextStyle get caption =>
      _isDarkMode ? AppDarkTextStyles.caption : AppTextStyles.caption;
  static TextStyle get headerTitle =>
      _isDarkMode ? AppDarkTextStyles.headerTitle : AppTextStyles.headerTitle;
  static TextStyle get footerLink =>
      _isDarkMode ? AppDarkTextStyles.footerLink : AppTextStyles.footerLink;
  static TextStyle get footerBrand =>
      _isDarkMode ? AppDarkTextStyles.footerBrand : AppTextStyles.footerBrand;
  static TextStyle get buttonSmall =>
      _isDarkMode ? AppDarkTextStyles.buttonSmall : AppTextStyles.buttonSmall;

  // Theme-aware decorations
  static List<BoxShadow> get shadowLight =>
      _isDarkMode ? AppDarkDecorations.shadowLight : AppDecorations.shadowLight;
  static List<BoxShadow> get shadowMedium => _isDarkMode
      ? AppDarkDecorations.shadowMedium
      : AppDecorations.shadowMedium;
  static List<BoxShadow> get shadowDark =>
      _isDarkMode ? AppDarkDecorations.shadowDark : AppDecorations.shadowDark;
  static List<BoxShadow> get sidebarShadow => _isDarkMode
      ? AppDarkDecorations.sidebarShadow
      : AppDecorations.sidebarShadow;
  static List<BoxShadow> get headerShadow => _isDarkMode
      ? AppDarkDecorations.headerShadow
      : AppDecorations.headerShadow;
  static List<BoxShadow> get rightSidebarShadow => _isDarkMode
      ? AppDarkDecorations.rightSidebarShadow
      : AppDecorations.rightSidebarShadow;

  // Theme-aware course card colors (same for both themes)
  static Color get coursePurple => AppColors.coursePurple;
  static Color get coursePink => AppColors.coursePink;
  static Color get courseGreen => AppColors.courseGreen;
  static Color get courseOrange => AppColors.courseOrange;
  static Color get courseIndigo => AppColors.courseIndigo;

  // Theme-aware status colors (same for both themes)
  static Color get success => AppColors.success;
  static Color get warning => AppColors.warning;
  static Color get error => AppColors.error;
  static Color get info => AppColors.info;
  static Color get closed => AppColors.closed;

  // Theme-aware accessibility colors (same for both themes)
  static Color get accessibilityYellow => AppColors.accessibilityYellow;
  static Color get accessibilityBlue => AppColors.accessibilityBlue;
  static Color get accessibilityGreen => AppColors.accessibilityGreen;
  static Color get accessibilityGrey => AppColors.accessibilityGrey;
  static Color get accessibilityPurple => AppColors.accessibilityPurple;
  static Color get accessibilityOrange => AppColors.accessibilityOrange;

  // Primary colors (same for both themes)
  static Color get primary => AppColors.primary;
  static Color get primaryLight => AppColors.primaryLight;
  static Color get secondary => AppColors.secondary;
  static Color get accent => AppColors.accent;
  static Color get textWhite => AppColors.textWhite;
}

// Extension for easy theme-aware access
extension ThemeAwareColors on Color {
  static Color get background => ThemeManager.backgroundColor;
  static Color get surface => ThemeManager.surfaceColor;
  static Color get white => ThemeManager.whiteColor;
  static Color get textPrimary => ThemeManager.textPrimaryColor;
  static Color get textSecondary => ThemeManager.textSecondaryColor;
  static Color get textLight => ThemeManager.textLightColor;
  static Color get cardBackground => ThemeManager.cardBackgroundColor;
}

extension ThemeAwareTextStyles on TextStyle {
  static TextStyle get headlineLarge => ThemeManager.headlineLarge;
  static TextStyle get headlineMedium => ThemeManager.headlineMedium;
  static TextStyle get headlineSmall => ThemeManager.headlineSmall;
  static TextStyle get bodyLarge => ThemeManager.bodyLarge;
  static TextStyle get bodyMedium => ThemeManager.bodyMedium;
  static TextStyle get bodySmall => ThemeManager.bodySmall;
  static TextStyle get caption => ThemeManager.caption;
  static TextStyle get headerTitle => ThemeManager.headerTitle;
  static TextStyle get footerLink => ThemeManager.footerLink;
  static TextStyle get footerBrand => ThemeManager.footerBrand;
  static TextStyle get buttonSmall => ThemeManager.buttonSmall;
}

extension ThemeAwareDecorations on List<BoxShadow> {
  static List<BoxShadow> get shadowLight => ThemeManager.shadowLight;
  static List<BoxShadow> get shadowMedium => ThemeManager.shadowMedium;
  static List<BoxShadow> get shadowDark => ThemeManager.shadowDark;
  static List<BoxShadow> get sidebarShadow => ThemeManager.sidebarShadow;
  static List<BoxShadow> get headerShadow => ThemeManager.headerShadow;
  static List<BoxShadow> get rightSidebarShadow =>
      ThemeManager.rightSidebarShadow;
}
