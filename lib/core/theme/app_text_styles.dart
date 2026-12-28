import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_colors.dart';

/// Every style is (font size, line height, weight, colour) from Figma.
abstract final class AppTextStyles {
  static TextStyle _style(
    double size,
    double lineHeight,
    FontWeight weight,
    Color color,
  ) {
    return TextStyle(
      fontFamily: 'Inter',
      fontSize: size,
      height: lineHeight / size,
      fontWeight: weight,
      color: color,
      leadingDistribution: TextLeadingDistribution.even,
    );
  }

  static final topBarTitle = _style(18, 24, FontWeight.w700, AppColors.surface)
      .copyWith(fontFamily: 'OpenSans');
  static final heading = _style(28, 34, FontWeight.w700, AppColors.text)
      .copyWith(fontFamily: 'OpenSans');
  static final subheading = _style(14, 20, FontWeight.w400, AppColors.textMuted);
  static final body = _style(16, 24, FontWeight.w400, AppColors.textMuted);
  static final label = _style(13, 18, FontWeight.w600, AppColors.text);
  static final input = _style(15, 22, FontWeight.w400, AppColors.text);
  static final hint = _style(15, 22, FontWeight.w400, AppColors.textMuted);
  static final helper = _style(12, 16, FontWeight.w400, AppColors.textMuted);
  static final buttonLabel = _style(15, 20, FontWeight.w700, AppColors.surface);
}
