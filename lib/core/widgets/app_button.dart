import 'package:flutter/material.dart';
import 'package:gst_filing/core/theme/app_gradient.dart';
import 'package:gst_filing/core/theme/app_radius.dart';
import 'package:gst_filing/core/theme/app_shadows.dart';
import 'package:gst_filing/core/theme/app_spacing.dart';


class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool enabled;
  final Widget? icon;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = !enabled || isLoading;

    return Opacity(
      opacity: isDisabled ? 0.6 : 1,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          gradient: isDisabled ? null : AppGradients.primaryButton,
          color: isDisabled ? Colors.grey.shade400 : null,
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: isDisabled ? [] : [AppShadows.button],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.md),
            onTap: isDisabled ? null : onPressed,
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (icon != null) ...[
                          icon!,
                          const SizedBox(width: AppSpacing.sm),
                        ],
                        Text(
                          text,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}