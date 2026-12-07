import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/app_colors.dart';
import 'package:jatra_flow/core/app_dimens.dart';
import 'package:jatra_flow/core/app_text_styles.dart';

/// Filled navy button, 46px tall ("Button/..." in Figma).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimens.buttonHeight,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: AppColors.navy,
          foregroundColor: AppColors.surface,
          textStyle: AppTextStyles.buttonLabel,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.radius),
          ),
        ),
        child: Text(label),
      ),
    );
  }
}
