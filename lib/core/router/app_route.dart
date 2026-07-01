import 'package:go_router/go_router.dart';
import 'package:gst_filing/core/constants/app_constants.dart';
import 'package:gst_filing/features/auth/presentation/screens/login_screen.dart';
import 'package:gst_filing/features/clients/presentation/screens/client_list.dart';
import 'package:gst_filing/features/clients/presentation/screens/return_detail_screen.dart';
import 'package:gst_filing/features/dashboard/presentation/screens/dashboard_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppConstants.login,
  routes: [
    GoRoute(
      path: AppConstants.login,
      builder: (context, state) => LoginScreen(),
    ),

    GoRoute(
      path: AppConstants.dashboard,
      builder: (context, state) => DashboardScreen(),
    ),

    GoRoute(
      path: AppConstants.clientList,
      builder: (context, state) => ClientListScreen(),
    ),

    GoRoute(
      path: AppConstants.gstReturnDetail,
      builder: (context, state) => ReturnsDetailScreen(),
    ),
  ],
);
