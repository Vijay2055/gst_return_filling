import 'package:flutter/material.dart';
import 'package:gst_filing/core/theme/app_colors.dart';
import 'package:gst_filing/core/theme/app_spacing.dart';



class RememberMeTile extends StatefulWidget {
  const RememberMeTile({super.key});

  @override
  State<RememberMeTile> createState() => _RememberMeTileState();
}

class _RememberMeTileState extends State<RememberMeTile> {
  bool remember = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //------------------------------------------------
        // Checkbox
        //------------------------------------------------

        Transform.scale(
          scale: 0.95,
          child: Checkbox(
            value: remember,
            onChanged: (value) {
              setState(() {
                remember = value ?? false;
              });
            },
            activeColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),

        const SizedBox(width: AppSpacing.xs),

        //------------------------------------------------
        // Text
        //------------------------------------------------

        const Text(
          "Remember me",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),

        const Spacer(),

        //------------------------------------------------
        // Forgot Password
        //------------------------------------------------

        GestureDetector(
          onTap: () {
            // TODO: Navigate to forgot password
          },
          child: const Text(
            "Forgot Password?",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}