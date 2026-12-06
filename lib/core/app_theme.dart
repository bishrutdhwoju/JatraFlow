import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/app_colors.dart';

abstract final class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.light(
      primary: AppColors.navy,
      onPrimary: AppColors.surface,
      surface: AppColors.surface,
      onSurface: AppColors.text,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.navy,
      selectionHandleColor: AppColors.navy,
    ),
  );
}
