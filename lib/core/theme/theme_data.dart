import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_colors.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';
import 'package:jatra_flow/core/theme/app_text_styles.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      backgroundColor: AppColors.navy,
      foregroundColor: AppColors.surface,
      titleTextStyle: AppTextStyles.topBarTitle,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.surface,
        elevation: 0,
        textStyle: AppTextStyles.buttonLabel,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radius),
        ),
      ),
    ),
    colorScheme: const ColorScheme.light(
      primary: AppColors.navy,
      onPrimary: AppColors.surface,
      surface: AppColors.surface,
      onSurface: AppColors.text,
      onSurfaceVariant: AppColors.textMuted,
      outlineVariant: AppColors.border,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.navy,
      selectionHandleColor: AppColors.navy,
    ),
  );
}
