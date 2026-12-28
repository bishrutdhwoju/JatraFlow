import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';

/// Filled navy button, 46px tall ("Button/..." in Figma).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimens.buttonHeight,
      child: ElevatedButton(onPressed: onPressed, child: Text(label)),
    );
  }
}
