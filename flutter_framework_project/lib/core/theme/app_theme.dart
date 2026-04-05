import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';
import '../constants/app_typography.dart';

class AppTheme {
  AppTheme._();

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.primaryDark,
        secondary: AppColors.secondary,
        onSecondary: Colors.white,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.secondaryDark,
        tertiary: AppColors.accent,
        onTertiary: Colors.white,
        error: AppColors.error,
        onError: Colors.white,
        errorContainer: AppColors.errorLight,
        onErrorContainer: AppColors.error,
        background: AppColors.background,
        onBackground: AppColors.onBackground,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        surfaceVariant: AppColors.surfaceVariant,
        onSurfaceVariant: AppColors.onSurfaceVariant,
        outline: AppColors.border,
        shadow: AppColors.shadow,
      ),
      scaffoldBackgroundColor: AppColors.background,
      textTheme: _lightTextTheme,
      appBarTheme: _lightAppBarTheme,
      bottomNavigationBarTheme: _lightBottomNavTheme,
      cardTheme: _cardTheme,
      elevatedButtonTheme: _elevatedButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      textButtonTheme: _textButtonTheme,
      inputDecorationTheme: _inputDecorationTheme,
      chipTheme: _chipTheme,
      dialogTheme: _dialogTheme,
      bottomSheetTheme: _bottomSheetTheme,
      snackBarTheme: _snackBarTheme,
      dividerTheme: _dividerTheme,
      switchTheme: _switchTheme,
      checkboxTheme: _checkboxTheme,
      radioTheme: _radioTheme,
      sliderTheme: _sliderTheme,
      progressIndicatorTheme: _progressIndicatorTheme,
      tabBarTheme: _tabBarTheme,
      floatingActionButtonTheme: _floatingActionButtonTheme,
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryLight,
        onPrimary: AppColors.onBackground,
        primaryContainer: AppColors.primaryDark,
        onPrimaryContainer: Colors.white,
        secondary: AppColors.secondaryLight,
        onSecondary: AppColors.onBackground,
        secondaryContainer: AppColors.secondaryDark,
        onSecondaryContainer: Colors.white,
        tertiary: AppColors.accentLight,
        onTertiary: AppColors.onBackground,
        error: AppColors.error,
        onError: Colors.white,
        errorContainer: AppColors.errorLight,
        onErrorContainer: AppColors.error,
        background: AppColors.darkBackground,
        onBackground: AppColors.onDarkBackground,
        surface: AppColors.darkSurface,
        onSurface: AppColors.onDarkSurface,
        surfaceVariant: AppColors.darkSurfaceVariant,
        onSurfaceVariant: AppColors.onDarkSurfaceVariant,
        outline: AppColors.borderDark,
        shadow: AppColors.shadowDark,
      ),
      scaffoldBackgroundColor: AppColors.darkBackground,
      textTheme: _darkTextTheme,
      appBarTheme: _darkAppBarTheme,
      bottomNavigationBarTheme: _darkBottomNavTheme,
      cardTheme: _cardTheme,
      elevatedButtonTheme: _elevatedButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      textButtonTheme: _textButtonTheme,
      inputDecorationTheme: _inputDecorationThemeDark,
      chipTheme: _chipThemeDark,
      dialogTheme: _dialogThemeDark,
      bottomSheetTheme: _bottomSheetThemeDark,
      snackBarTheme: _snackBarThemeDark,
      dividerTheme: _dividerThemeDark,
      switchTheme: _switchTheme,
      checkboxTheme: _checkboxTheme,
      radioTheme: _radioTheme,
      sliderTheme: _sliderThemeDark,
      progressIndicatorTheme: _progressIndicatorTheme,
      tabBarTheme: _tabBarThemeDark,
      floatingActionButtonTheme: _floatingActionButtonTheme,
    );
  }

  // Text Themes
  static TextTheme get _lightTextTheme {
    return TextTheme(
      displayLarge: AppTypography.displayLarge.copyWith(color: AppColors.onBackground),
      displayMedium: AppTypography.displayMedium.copyWith(color: AppColors.onBackground),
      displaySmall: AppTypography.displaySmall.copyWith(color: AppColors.onBackground),
      headlineLarge: AppTypography.headlineLarge.copyWith(color: AppColors.onBackground),
      headlineMedium: AppTypography.headlineMedium.copyWith(color: AppColors.onBackground),
      headlineSmall: AppTypography.headlineSmall.copyWith(color: AppColors.onBackground),
      titleLarge: AppTypography.titleLarge.copyWith(color: AppColors.onBackground),
      titleMedium: AppTypography.titleMedium.copyWith(color: AppColors.onSurface),
      titleSmall: AppTypography.titleSmall.copyWith(color: AppColors.onSurfaceVariant),
      bodyLarge: AppTypography.bodyLarge.copyWith(color: AppColors.onSurface),
      bodyMedium: AppTypography.bodyMedium.copyWith(color: AppColors.onSurface),
      bodySmall: AppTypography.bodySmall.copyWith(color: AppColors.onSurfaceVariant),
      labelLarge: AppTypography.labelLarge.copyWith(color: AppColors.onSurface),
      labelMedium: AppTypography.labelMedium.copyWith(color: AppColors.onSurfaceVariant),
      labelSmall: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
    );
  }

  static TextTheme get _darkTextTheme {
    return TextTheme(
      displayLarge: AppTypography.displayLarge.copyWith(color: AppColors.onDarkBackground),
      displayMedium: AppTypography.displayMedium.copyWith(color: AppColors.onDarkBackground),
      displaySmall: AppTypography.displaySmall.copyWith(color: AppColors.onDarkBackground),
      headlineLarge: AppTypography.headlineLarge.copyWith(color: AppColors.onDarkBackground),
      headlineMedium: AppTypography.headlineMedium.copyWith(color: AppColors.onDarkBackground),
      headlineSmall: AppTypography.headlineSmall.copyWith(color: AppColors.onDarkBackground),
      titleLarge: AppTypography.titleLarge.copyWith(color: AppColors.onDarkBackground),
      titleMedium: AppTypography.titleMedium.copyWith(color: AppColors.onDarkSurface),
      titleSmall: AppTypography.titleSmall.copyWith(color: AppColors.onDarkSurfaceVariant),
      bodyLarge: AppTypography.bodyLarge.copyWith(color: AppColors.onDarkSurface),
      bodyMedium: AppTypography.bodyMedium.copyWith(color: AppColors.onDarkSurface),
      bodySmall: AppTypography.bodySmall.copyWith(color: AppColors.onDarkSurfaceVariant),
      labelLarge: AppTypography.labelLarge.copyWith(color: AppColors.onDarkSurface),
      labelMedium: AppTypography.labelMedium.copyWith(color: AppColors.onDarkSurfaceVariant),
      labelSmall: AppTypography.labelSmall.copyWith(color: AppColors.onDarkSurfaceVariant),
    );
  }

  // AppBar Themes
  static AppBarTheme get _lightAppBarTheme {
    return AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.onBackground,
      titleTextStyle: AppTypography.titleLarge.copyWith(
        color: AppColors.onBackground,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(
        color: AppColors.onBackground,
        size: 24.w,
      ),
    );
  }

  static AppBarTheme get _darkAppBarTheme {
    return AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.darkBackground,
      foregroundColor: AppColors.onDarkBackground,
      titleTextStyle: AppTypography.titleLarge.copyWith(
        color: AppColors.onDarkBackground,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(
        color: AppColors.onDarkBackground,
        size: 24.w,
      ),
    );
  }

  // Bottom Navigation Themes
  static BottomNavigationBarThemeData get _lightBottomNavTheme {
    return BottomNavigationBarThemeData(
      backgroundColor: AppColors.background,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.onSurfaceVariant,
      selectedLabelStyle: AppTypography.labelSmall,
      unselectedLabelStyle: AppTypography.labelSmall,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    );
  }

  static BottomNavigationBarThemeData get _darkBottomNavTheme {
    return BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkSurface,
      selectedItemColor: AppColors.primaryLight,
      unselectedItemColor: AppColors.onDarkSurfaceVariant,
      selectedLabelStyle: AppTypography.labelSmall,
      unselectedLabelStyle: AppTypography.labelSmall,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    );
  }

  // Card Theme
  static CardTheme get _cardTheme {
    return CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      margin: EdgeInsets.zero,
    );
  }

  // Button Themes
  static ElevatedButtonThemeData get _elevatedButtonTheme {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        textStyle: AppTypography.labelLarge,
        minimumSize: Size(0, 56.h),
      ),
    );
  }

  static OutlinedButtonThemeData get _outlinedButtonTheme {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        side: BorderSide(width: 1.5),
        textStyle: AppTypography.labelLarge,
        minimumSize: Size(0, 56.h),
      ),
    );
  }

  static TextButtonThemeData get _textButtonTheme {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        textStyle: AppTypography.labelLarge,
      ),
    );
  }

  // Input Decoration Themes
  static InputDecorationTheme get _inputDecorationTheme {
    return InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceVariant,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColors.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColors.error, width: 2),
      ),
      hintStyle: AppTypography.bodyLarge.copyWith(
        color: AppColors.onSurfaceVariant.withOpacity(0.6),
      ),
      labelStyle: AppTypography.bodyLarge,
      errorStyle: AppTypography.bodySmall.copyWith(color: AppColors.error),
    );
  }

  static InputDecorationTheme get _inputDecorationThemeDark {
    return InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurfaceVariant,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColors.primaryLight, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColors.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColors.error, width: 2),
      ),
      hintStyle: AppTypography.bodyLarge.copyWith(
        color: AppColors.onDarkSurfaceVariant.withOpacity(0.6),
      ),
      labelStyle: AppTypography.bodyLarge,
      errorStyle: AppTypography.bodySmall.copyWith(color: AppColors.error),
    );
  }

  // Chip Themes
  static ChipThemeData get _chipTheme {
    return ChipThemeData(
      backgroundColor: AppColors.surfaceVariant,
      selectedColor: AppColors.primaryContainer,
      labelStyle: AppTypography.labelLarge,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
    );
  }

  static ChipThemeData get _chipThemeDark {
    return ChipThemeData(
      backgroundColor: AppColors.darkSurfaceVariant,
      selectedColor: AppColors.primaryDark,
      labelStyle: AppTypography.labelLarge.copyWith(color: AppColors.onDarkSurface),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
    );
  }

  // Dialog Themes
  static DialogTheme get _dialogTheme {
    return DialogTheme(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      backgroundColor: AppColors.background,
      titleTextStyle: AppTypography.headlineSmall,
      contentTextStyle: AppTypography.bodyMedium,
    );
  }

  static DialogTheme get _dialogThemeDark {
    return DialogTheme(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      backgroundColor: AppColors.darkSurface,
      titleTextStyle: AppTypography.headlineSmall.copyWith(color: AppColors.onDarkBackground),
      contentTextStyle: AppTypography.bodyMedium.copyWith(color: AppColors.onDarkSurface),
    );
  }

  // Bottom Sheet Themes
  static BottomSheetThemeData get _bottomSheetTheme {
    return BottomSheetThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      backgroundColor: AppColors.background,
      modalElevation: 8,
    );
  }

  static BottomSheetThemeData get _bottomSheetThemeDark {
    return BottomSheetThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      backgroundColor: AppColors.darkSurface,
      modalElevation: 8,
    );
  }

  // SnackBar Themes
  static SnackBarThemeData get _snackBarTheme {
    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      contentTextStyle: AppTypography.bodyMedium.copyWith(color: Colors.white),
    );
  }

  static SnackBarThemeData get _snackBarThemeDark {
    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      contentTextStyle: AppTypography.bodyMedium.copyWith(color: Colors.white),
    );
  }

  // Divider Themes
  static DividerThemeData get _dividerTheme {
    return DividerThemeData(
      color: AppColors.divider,
      thickness: 1,
      space: 1,
    );
  }

  static DividerThemeData get _dividerThemeDark {
    return DividerThemeData(
      color: AppColors.dividerDark,
      thickness: 1,
      space: 1,
    );
  }

  // Switch Theme
  static SwitchThemeData get _switchTheme {
    return SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.primary;
        }
        return AppColors.onSurfaceVariant;
      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.primaryContainer;
        }
        return AppColors.surfaceVariant;
      }),
    );
  }

  // Checkbox Theme
  static CheckboxThemeData get _checkboxTheme {
    return CheckboxThemeData(
      fillColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.primary;
        }
        return Colors.transparent;
      }),
      checkColor: MaterialStateProperty.all(Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.r),
      ),
    );
  }

  // Radio Theme
  static RadioThemeData get _radioTheme {
    return RadioThemeData(
      fillColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.primary;
        }
        return AppColors.onSurfaceVariant;
      }),
    );
  }

  // Slider Theme
  static SliderThemeData get _sliderTheme {
    return SliderThemeData(
      activeTrackColor: AppColors.primary,
      inactiveTrackColor: AppColors.surfaceVariant,
      thumbColor: AppColors.primary,
      overlayColor: AppColors.primary.withOpacity(0.12),
      valueIndicatorColor: AppColors.primary,
      valueIndicatorTextStyle: AppTypography.labelMedium.copyWith(color: Colors.white),
    );
  }

  static SliderThemeData get _sliderThemeDark {
    return SliderThemeData(
      activeTrackColor: AppColors.primaryLight,
      inactiveTrackColor: AppColors.darkSurfaceVariant,
      thumbColor: AppColors.primaryLight,
      overlayColor: AppColors.primaryLight.withOpacity(0.12),
      valueIndicatorColor: AppColors.primaryLight,
      valueIndicatorTextStyle: AppTypography.labelMedium.copyWith(color: AppColors.onBackground),
    );
  }

  // Progress Indicator Theme
  static ProgressIndicatorThemeData get _progressIndicatorTheme {
    return ProgressIndicatorThemeData(
      color: AppColors.primary,
      linearTrackColor: AppColors.surfaceVariant,
      circularTrackColor: AppColors.surfaceVariant,
    );
  }

  // Tab Bar Theme
  static TabBarTheme get _tabBarTheme {
    return TabBarTheme(
      labelStyle: AppTypography.labelLarge,
      unselectedLabelStyle: AppTypography.labelLarge,
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.onSurfaceVariant,
      indicatorColor: AppColors.primary,
      indicatorSize: TabBarIndicatorSize.tab,
    );
  }

  static TabBarTheme get _tabBarThemeDark {
    return TabBarTheme(
      labelStyle: AppTypography.labelLarge,
      unselectedLabelStyle: AppTypography.labelLarge,
      labelColor: AppColors.primaryLight,
      unselectedLabelColor: AppColors.onDarkSurfaceVariant,
      indicatorColor: AppColors.primaryLight,
      indicatorSize: TabBarIndicatorSize.tab,
    );
  }

  // Floating Action Button Theme
  static FloatingActionButtonThemeData get _floatingActionButtonTheme {
    return FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
    );
  }
}
