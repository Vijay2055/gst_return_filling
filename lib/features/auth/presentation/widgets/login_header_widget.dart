import 'package:flutter/material.dart';
import 'package:gst_filing/core/theme/app_gradient.dart';

import 'package:gst_filing/core/theme/app_spacing.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppGradients.header),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenPadding,
        ),
        child: Column(
          children: [
            const Spacer(),

            //------------------------------------------
            // Logo
            //------------------------------------------
            Container(
              height: 88,
              width: 88,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.12),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text("GST"),
              // child: Image.asset(
              //   'assets/images/government_logo.png',
              //   height: 64,
              //   fit: BoxFit.contain,
              // ),
            ),

            const SizedBox(height: AppSpacing.xl),

            //------------------------------------------
            // Title
            //------------------------------------------
            Text(
              'GSTR-1 | IFF',
              textAlign: TextAlign.center,
              style: textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: .4,
              ),
            ),

            const SizedBox(height: AppSpacing.xs),

            Text(
              'and GSTR-3B',
              textAlign: TextAlign.center,
              style: textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: .4,
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            //------------------------------------------
            // Subtitle
            //------------------------------------------
            Text(
              'Monthly Return Filing Portal',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(.92),
                fontWeight: FontWeight.w400,
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
