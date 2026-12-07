
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/app_colors.dart';
import 'package:jatra_flow/core/app_dimens.dart';
import 'package:jatra_flow/core/app_text_styles.dart';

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
    return Scaffold(
      backgroundColor: AppColors.background,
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
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        )
                      : null,
                ),
              ),

              // Illustration
              Image.asset(
                image,
                width: double.infinity,
                height: 270,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 24),

              // Heading
              Text(
                title,
                style: AppTextStyles.heading,
              ),

              const SizedBox(height: 8),

              // Description
              Text(
                description,
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 20),

              // Page indicators
              Row(
                children: List.generate(3, (index) {
                  final isActive = index == pageIndex;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 6),
                    width: isActive ? 22 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.navy
                          : AppColors.border,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),

              const Spacer(),

              // Main button
              SizedBox(
                height: AppDimens.buttonHeight,
                child: FilledButton(
                  onPressed: onNext,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    foregroundColor: AppColors.surface,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimens.radius,
                      ),
                    ),
                  ),
                  child: Text(
                    buttonText,
                    style: AppTextStyles.buttonLabel,
                  ),
                ),
              ),

              // Login link on final page
              if (showLogin) ...[
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    child: const Text.rich(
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
                              color: AppColors.navy,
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
