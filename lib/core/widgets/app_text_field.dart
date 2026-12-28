import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_colors.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';
import 'package:jatra_flow/core/theme/app_text_styles.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.helper,
    this.keyboardType,
    this.obscureText = false,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final String? helper;
  final TextInputType? keyboardType;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    OutlineInputBorder outline(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.radius),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppDimens.gapSmall,
      children: [
        Text(label, style: AppTextStyles.label),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: AppTextStyles.input,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.hint,
            helperText: helper,
            helperStyle: AppTextStyles.helper,
            helperMaxLines: 2,
            filled: true,
            fillColor: colors.surface,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 9,
            ),
            enabledBorder: outline(AppColors.border),
            focusedBorder: outline(colors.primary, 1.5),
            errorBorder: outline(colors.error),
            focusedErrorBorder: outline(colors.error, 1.5),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return '$label is required.';
            }
            return null;
          },
        ),
      ],
    );
  }
}
