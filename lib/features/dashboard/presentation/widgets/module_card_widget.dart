import 'package:flutter/material.dart';

class ModuleCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData iconData;
  final Color iconColor;
  final Color iconBgColor;
  final bool isActive;
  final VoidCallback onTap;

  const ModuleCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconData,
    required this.iconColor,
    required this.iconBgColor,
    required this.onTap,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    // Define clean color systems for active vs inactive state
    final cardColor = isActive
        ? Colors.white
        : const Color(0xFFF1F5F9); // Light slate gray when inactive
    final opacity = isActive
        ? 1.0
        : 0.45; // Smooth fade effect for inner text/icons

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: isActive
            ? onTap
            : null, // Disables touch interactions when inactive
        borderRadius: BorderRadius.circular(20),
        splashColor: iconColor.withOpacity(
          0.1,
        ), // Dynamic ripple color based on icon
        highlightColor: iconColor.withOpacity(0.05),
        child: Container(
          padding: const EdgeInsets.all(18.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFFE2E8F0).withOpacity(isActive ? 0.5 : 0.8),
              width: 1,
            ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: const Color(0xFF0F172A).withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null, // Remove shadow when inactive for a flat look
          ),
          child: Opacity(
            opacity: opacity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Module Icon Wrapper
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isActive ? iconBgColor : const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    iconData,
                    color: isActive ? iconColor : const Color(0xFF94A3B8),
                    size: 24,
                  ),
                ),

                // Content & Action indicator Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF64748B),
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Arrow navigation icon
                    const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF334155),
                      size: 20,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
