import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gst_filing/core/constants/app_constants.dart';
import 'package:gst_filing/core/theme/app_gap.dart';
import 'package:gst_filing/features/dashboard/presentation/widgets/custom_app_bar.dart';
import 'package:gst_filing/features/dashboard/presentation/widgets/module_card_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFF9FAFC,
      ), // Off-white/light-grey background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //---------------------------------------------------
              // Custom App Bar (Menu & Notification icons)
              //---------------------------------------------------
              CustomAppBar(),

              AppGap.h32,

              //---------------------------------------------------
              // Title & Subtitle Section
              //---------------------------------------------------
              const Text(
                'Dashboard',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A), // Dark Navy/Black text
                  letterSpacing: -0.5,
                ),
              ),
              AppGap.h4,
              const Text(
                'Quick access to your modules',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF64748B), // Slate/Grey subtitle text
                  fontWeight: FontWeight.w400,
                ),
              ),
              AppGap.h32,

              //---------------------------------------------------
              // Grid Layout for Modules
              //---------------------------------------------------
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio:
                      0.92, // To handle exact vertical height representation
                  children: [
                    ModuleCardWidget(
                      title: 'GST',
                      subtitle: 'View monthly\nreturns',
                      iconData: Icons.description_outlined,
                      iconColor: const Color(0xFF2563EB), // Rich Blue
                      iconBgColor: const Color(0xFFEFF6FF),
                      onTap: () {
                        context.push(AppConstants.clientList);
                      },
                    ),
                    ModuleCardWidget(
                      title: 'IFF',
                      isActive: false,
                      subtitle: 'Apply filters &\nview',
                      iconData: Icons.filter_alt_outlined,
                      iconColor: const Color(0xFF16A34A), // Emerald Green
                      iconBgColor: const Color(0xFFF0FDF4),
                      onTap: () {},
                    ),
                    ModuleCardWidget(
                      title: 'GSTR-3B',
                      isActive: false,
                      subtitle: 'File summary\nreturn',
                      iconData: Icons.calendar_today_outlined,
                      iconColor: const Color(0xFF7C3AED), // Purple
                      iconBgColor: const Color(0xFFF5F3FF),
                      onTap: () {},
                    ),
                    ModuleCardWidget(
                      title: 'Others',
                      subtitle: 'More tools &\nreports',
                      iconData: Icons.more_horiz,
                      iconColor: const Color(0xFF2563EB), // Blue
                      iconBgColor: const Color(0xFFEFF6FF),
                      onTap: () {
                        ScaffoldMessenger.of(context).clearSnackBars();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Working in progress")),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
