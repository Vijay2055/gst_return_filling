import 'package:flutter/material.dart';
import 'package:gst_filing/core/theme/app_colors.dart';
import 'package:gst_filing/core/theme/app_radius.dart';
import 'package:gst_filing/core/theme/app_shadows.dart';
import 'package:gst_filing/core/theme/app_spacing.dart';
import 'package:gst_filing/features/auth/presentation/widgets/login_form_widget.dart';
import 'package:gst_filing/features/auth/presentation/widgets/secure_footer.dart';

class LoginCard extends StatelessWidget {
  const LoginCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.xxl),
          topRight: Radius.circular(AppRadius.xxl),
        ),
        boxShadow: [AppShadows.card],
      ),
      child: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              // Bounces elegantly on iOS, behaves naturally on Android
              physics: const ClampingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  // Forces the contents to match the height of the container at minimum
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.card,
                      AppSpacing.xxxl,
                      AppSpacing.card,
                      AppSpacing.card,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //---------------------------------------------------
                        // Welcome Text
                        //---------------------------------------------------
                        Text(
                          'Welcome',
                          style: textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Sign in to continue',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxxl),

                        //---------------------------------------------------
                        // Login Form
                        //---------------------------------------------------
                        const LoginForm(),

                        // Replaced Spacer() with a flexible layout spacer safe for scrolling
                        const Expanded(child: SizedBox(height: AppSpacing.xl)),

                        //---------------------------------------------------
                        // Footer
                        //---------------------------------------------------
                        const SecureFooter(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
