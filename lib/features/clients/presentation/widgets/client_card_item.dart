import 'package:flutter/material.dart';

class ClientCardItem extends StatelessWidget {
  final String name;
  final String gstin;
  final String initials;
  final Color brandColor;
  final VoidCallback onTap;

  const ClientCardItem({
    required this.name,
    required this.gstin,
    required this.initials,
    required this.brandColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE2E8F0).withOpacity(0.6),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              // Dynamic Leading Circle Avatar Wrapper
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: brandColor.withOpacity(
                    0.1,
                  ), // Ultra light pastel accent
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: TextStyle(
                      color: brandColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Title and GSTIN Strings Layout
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      gstin,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF94A3B8), // Slate Muted gray text
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),

              // Chevron Action Icon
              const Icon(
                Icons.chevron_right,
                color: Color(0xFF334155),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
