import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(AppDimens.topBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      toolbarHeight: AppDimens.topBarHeight,
      leadingWidth: 48,
      titleSpacing: Navigator.canPop(context) ? 0 : AppDimens.pagePadding,
      title: Text(title),
    );
  }
}
