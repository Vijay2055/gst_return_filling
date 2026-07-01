import 'package:flutter/material.dart';
import 'package:gst_filing/core/theme/app_colors.dart';
import 'package:gst_filing/core/theme/app_icon.dart';
import 'package:gst_filing/core/theme/app_spacing.dart';

class SecureFooter extends StatelessWidget {
  const SecureFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //------------------------------------------------
          // Shield Icon
          //------------------------------------------------
          const Icon(
            Icons.lock_outline,
            size: AppIconSize.sm,
            color: AppColors.textSecondary,
          ),

          const SizedBox(width: AppSpacing.xs),

          //------------------------------------------------
          // Text
          //------------------------------------------------
          Text(
            "Secure login powered by Electrocom",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
