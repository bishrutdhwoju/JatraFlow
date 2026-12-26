import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/app_dimens.dart';
import 'package:jatra_flow/core/app_text_styles.dart';
import 'package:jatra_flow/widgets/app_top_bar.dart';

/// Shared layout of the form screens:
/// navy top bar, heading + subheading, then the children with 16px gaps.
class FormPageScaffold extends StatelessWidget {
  const FormPageScaffold({
    super.key,
    required this.barTitle,
    required this.title,
    required this.subtitle,
    required this.children,
    this.showBrand = false,
  });

  final String barTitle;
  final String title;
  final String subtitle;
  final List<Widget> children;
  final bool showBrand;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(title: barTitle),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(AppDimens.pagePadding)
              .copyWith(top: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppDimens.gap,
            children: [
              Column(
                crossAxisAlignment: showBrand
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                spacing: AppDimens.gapSmall,
                children: [
                  if (showBrand)
                    Image.asset('assets/images/jatraflow_icon.png', height: 80),
                  Text(
                    title,
                    style: showBrand
                        ? AppTextStyles.heading.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : AppTextStyles.heading,
                  ),
                  Text(
                    subtitle,
                    textAlign: showBrand ? TextAlign.center : TextAlign.start,
                    style: AppTextStyles.subheading,
                  ),
                ],
              ),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}
