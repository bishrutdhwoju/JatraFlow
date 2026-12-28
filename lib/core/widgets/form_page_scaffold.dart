import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';
import 'package:jatra_flow/core/theme/app_text_styles.dart';
import 'package:jatra_flow/core/widgets/app_top_bar.dart';

/// Shared header and scrollable layout for login and signup.
class FormPageScaffold extends StatelessWidget {
  const FormPageScaffold({
    super.key,
    required this.barTitle,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String barTitle;
  final String title;
  final String subtitle;
  final List<Widget> children;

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
                spacing: AppDimens.gapSmall,
                children: [
                  Image.asset('assets/images/splash/jatraflow_icon.png', height: 80),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.heading.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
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
