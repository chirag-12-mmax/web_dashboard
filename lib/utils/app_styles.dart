import 'package:flutter/material.dart';

// App Colors
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFFD4AF37); // Dark gold
  static const Color primaryLight = Color(0xFFF4E4BC); // Light gold
  static const Color secondary = Color(0xFF9C27B0); // Purple
  static const Color accent = Color(0xFFE91E63); // Pink

  // Background Colors
  static const Color white = Colors.white;
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Colors.white;

    static const gold = Color(0xFFB88A19);  static const white70 = Colors.white70;
  static const beige = Color(0xFFF5EEDC);
  static const blue = Color(0xFF2196F3);
  static const pink = Color(0xFFE91E63);
  static const green = Color(0xFF4CAF50);
  static const orange = Color(0xFFFF9800);
  static const blueDark = Color(0xFF3F51B5);
  static const grey800 = Color(0xFF424242);
  static const grey600 = Color(0xFF757575);
  static const grey200 = Color(0xFFEEEEEE);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textLight = Color(0xFFBDBDBD);
  static const Color textWhite = Colors.white;

  // Status Colors
  static const Color success = Color(0xFF4CAF50); // Green
  static const Color warning = Color(0xFFFF9800); // Orange
  static const Color error = Color(0xFFF44336); // Red
  static const Color info = Color(0xFF2196F3); // Blue
  static const Color closed = Color(0xFF3F51B5); // Indigo

  // Course Card Colors
  static const Color coursePurple = Color(0xFF9C27B0);
  static const Color coursePink = Color(0xFFE91E63);
  static const Color courseGreen = Color(0xFF4CAF50);
  static const Color courseOrange = Color(0xFFFF9800);
  static const Color courseIndigo = Color(0xFF3F51B5);

  // Accessibility Colors
  static const Color accessibilityYellow = Color(0xFFFFEB3B);
  static const Color accessibilityBlue = Color(0xFF03A9F4);
  static const Color accessibilityGreen = Color(0xFF4CAF50);
  static const Color accessibilityGrey = Color(0xFF9E9E9E);
  static const Color accessibilityPurple = Color(0xFF9C27B0);
  static const Color accessibilityOrange = Color(0xFFFF9800);

  // Shadow Colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowMedium = Color(0x33000000);
  static const Color shadowDark = Color(0x66000000);
}

// Dark Theme Colors
class AppDarkColors {
  // Primary Colors (same for dark theme)
  static const Color primary = Color(0xFFD4AF37); // Dark gold
  static const Color primaryLight = Color(0xFFF4E4BC); // Light gold
  static const Color secondary = Color(0xFF9C27B0); // Purple
  static const Color accent = Color(0xFFE91E63); // Pink

  // Background Colors
  static const Color white = Color(0xFF121212); // Dark background
  static const Color background = Color(0xFF1E1E1E); // Darker background
  static const Color surface = Color(0xFF2D2D2D); // Dark surface
  static const Color cardBackground = Color(0xFF2D2D2D); // Dark card background

  // Text Colors
  static const Color textPrimary = Color(0xFFE0E0E0); // Light text
  static const Color textSecondary = Color(0xFFB0B0B0); // Medium light text
  static const Color textLight = Color(0xFF808080); // Light gray text
  static const Color textWhite = Colors.white;

  // Status Colors (same for dark theme)
  static const Color success = Color(0xFF4CAF50); // Green
  static const Color warning = Color(0xFFFF9800); // Orange
  static const Color error = Color(0xFFF44336); // Red
  static const Color info = Color(0xFF2196F3); // Blue
  static const Color closed = Color(0xFF3F51B5); // Indigo

  // Course Card Colors (same for dark theme)
  static const Color coursePurple = Color(0xFF9C27B0);
  static const Color coursePink = Color(0xFFE91E63);
  static const Color courseGreen = Color(0xFF4CAF50);
  static const Color courseOrange = Color(0xFFFF9800);
  static const Color courseIndigo = Color(0xFF3F51B5);

  // Accessibility Colors (same for dark theme)
  static const Color accessibilityYellow = Color(0xFFFFEB3B);
  static const Color accessibilityBlue = Color(0xFF03A9F4);
  static const Color accessibilityGreen = Color(0xFF4CAF50);
  static const Color accessibilityGrey = Color(0xFF9E9E9E);
  static const Color accessibilityPurple = Color(0xFF9C27B0);
  static const Color accessibilityOrange = Color(0xFFFF9800);

  // Shadow Colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowMedium = Color(0x33000000);
  static const Color shadowDark = Color(0x66000000);
}

// App Text Styles
class AppTextStyles {
  // Headlines
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Body Text
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  // Caption Text
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  // Button Text
  static const TextStyle buttonLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textWhite,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textWhite,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textWhite,
  );

  // Course Card Text
  static const TextStyle courseTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.textWhite,
  );

  static const TextStyle courseCode = TextStyle(
    fontSize: 14,
    color: AppColors.textWhite,
  );

  static const TextStyle courseStatus = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textWhite,
  );

  // Sidebar Text
  static const TextStyle sidebarLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textWhite,
  );

  // Header Text
  static const TextStyle headerTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Footer Text
  static const TextStyle footerLink = TextStyle(
    fontSize: 10,
    color: AppColors.textSecondary,
  );

  static const TextStyle footerBrand = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.info,
  );
}

// Dark Theme Text Styles
class AppDarkTextStyles {
  // Headlines
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppDarkColors.textPrimary,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppDarkColors.textPrimary,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppDarkColors.textPrimary,
  );

  // Body Text
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: AppDarkColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppDarkColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppDarkColors.textSecondary,
  );

  // Caption Text
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppDarkColors.textSecondary,
  );

  // Button Text
  static const TextStyle buttonLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppDarkColors.textWhite,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppDarkColors.textWhite,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppDarkColors.textWhite,
  );

  // Course Card Text
  static const TextStyle courseTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppDarkColors.textWhite,
  );

  static const TextStyle courseCode = TextStyle(
    fontSize: 14,
    color: AppDarkColors.textWhite,
  );

  static const TextStyle courseStatus = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppDarkColors.textWhite,
  );

  // Sidebar Text
  static const TextStyle sidebarLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppDarkColors.textWhite,
  );

  // Header Text
  static const TextStyle headerTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppDarkColors.textPrimary,
  );

  // Footer Text
  static const TextStyle footerLink = TextStyle(
    fontSize: 10,
    color: AppDarkColors.textSecondary,
  );

  static const TextStyle footerBrand = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppDarkColors.info,
  );
}



// App Dimensions
class AppDimensions {
  // Padding
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Margins
  static const double marginSmall = 4.0;
  static const double marginMedium = 8.0;
  static const double marginLarge = 16.0;
  static const double marginXLarge = 24.0;

  // Border Radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXLarge = 16.0;
  static const double radiusXXLarge = 20.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 20.0;
  static const double iconLarge = 24.0;
  static const double iconXLarge = 28.0;

  // Heights
  static const double headerHeight = 80.0;
  static const double sidebarWidth = 120.0;
  static const double sidebarCollapsedWidth = 60.0;
  static const double rightSidebarWidth = 280.0;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 800);
}

// App Decorations
class AppDecorations {
  // Box Shadows
  static const List<BoxShadow> shadowLight = [
    BoxShadow(
      color: AppColors.shadowLight,
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: AppColors.shadowMedium,
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> shadowDark = [
    BoxShadow(
      color: AppColors.shadowDark,
      blurRadius: 12,
      offset: Offset(0, 6),
    ),
  ];

  // Sidebar Shadow
  static const List<BoxShadow> sidebarShadow = [
    BoxShadow(
      color: AppColors.shadowLight,
      blurRadius: 4,
      offset: Offset(2, 0),
    ),
  ];

  // Header Shadow
  static const List<BoxShadow> headerShadow = [
    BoxShadow(
      color: AppColors.shadowLight,
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  // Right Sidebar Shadow
  static const List<BoxShadow> rightSidebarShadow = [
    BoxShadow(
      color: AppColors.shadowLight,
      blurRadius: 4,
      offset: Offset(-2, 0),
    ),
  ];
}

// Dark Theme Decorations
class AppDarkDecorations {
  // Box Shadows
  static const List<BoxShadow> shadowLight = [
    BoxShadow(
      color: AppDarkColors.shadowLight,
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: AppDarkColors.shadowMedium,
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> shadowDark = [
    BoxShadow(
      color: AppDarkColors.shadowDark,
      blurRadius: 12,
      offset: Offset(0, 6),
    ),
  ];

  // Sidebar Shadow
  static const List<BoxShadow> sidebarShadow = [
    BoxShadow(
      color: AppDarkColors.shadowLight,
      blurRadius: 4,
      offset: Offset(2, 0),
    ),
  ];

  // Header Shadow
  static const List<BoxShadow> headerShadow = [
    BoxShadow(
      color: AppDarkColors.shadowLight,
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  // Right Sidebar Shadow
  static const List<BoxShadow> rightSidebarShadow = [
    BoxShadow(
      color: AppDarkColors.shadowLight,
      blurRadius: 4,
      offset: Offset(-2, 0),
    ),
  ];
}
