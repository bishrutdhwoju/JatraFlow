import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_colors.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';
import 'package:jatra_flow/core/theme/app_text_styles.dart';

/// Navy 56px bar ("Bar/Top" in Figma).
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(AppDimens.topBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: AppDimens.topBarHeight,
      backgroundColor: AppColors.navy,
      foregroundColor: AppColors.surface,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      leadingWidth: 48,
      titleSpacing: 0,
      leading: IconButton(
        onPressed: () => Navigator.of(context).maybePop(),
        icon: const Icon(Icons.arrow_back, size: 24),
        color: AppColors.surface,
        tooltip: 'Back',
      ),
      title: Text(title, style: AppTextStyles.topBarTitle),
    );
  }
}
