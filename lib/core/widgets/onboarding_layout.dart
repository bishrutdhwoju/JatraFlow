import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_colors.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';
import 'package:jatra_flow/core/theme/app_text_styles.dart';

import 'package:jatra_flow/core/widgets/primary_button.dart';

class OnboardingLayout extends StatelessWidget {
  const OnboardingLayout({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.pageIndex,
    required this.buttonText,
    required this.onNext,
    this.showSkip = true,
    this.showLogin = false,
    this.onSkip,
  });

  final String image;
  final String title;
  final String description;
  final int pageIndex;
  final String buttonText;
  final VoidCallback onNext;
  final bool showSkip;
  final bool showLogin;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.pagePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Skip button
              SizedBox(
                height: 44,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: showSkip
                      ? TextButton(
                          onPressed: onSkip,
                          child: Text(
                            'Skip',
                            style: AppTextStyles.label.copyWith(
                              color: colors.primary,
                            ),
                          ),
                        )
                      : null,
                ),
              ),

              Expanded(child: Image.asset(image, fit: BoxFit.contain)),
              const SizedBox(height: 24),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTextStyles.heading.copyWith(color: colors.primary),
              ),

              const SizedBox(height: 8),

              // Description
              Text(
                description,
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 20),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  final isActive = index == pageIndex;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 6),
                    width: isActive ? 22 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: isActive ? colors.primary : AppColors.border,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 36),

              PrimaryButton(label: buttonText, onPressed: onNext),
              if (showLogin) ...[
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'I already have an account · ',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                          TextSpan(
                            text: 'Log in',
                            style: TextStyle(
                              color: colors.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
