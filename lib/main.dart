import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/config/app_router.dart';

import 'constants/app_routes.dart';
import 'constants/app_theme.dart';
import 'controllers/auth_controller.dart';
import 'controllers/company_controller.dart';
import 'controllers/dashboard_controller.dart';
import 'controllers/navigation_controller.dart';
import 'controllers/notification_controller.dart';
import 'controllers/profile_controller.dart';
import 'controllers/progress_report_controller.dart';
import 'controllers/project_controller.dart';
import 'controllers/task_controller.dart';

void main() {
  runApp(const SiteRelayApp());
}

class SiteRelayApp extends StatelessWidget {
  final String initialRoute;

  const SiteRelayApp({super.key, this.initialRoute = AppRoutes.splash});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthController>(create: (_) => AuthController()),
        ChangeNotifierProvider<NavigationController>(
          create: (_) => NavigationController(),
        ),
        ChangeNotifierProvider<DashboardController>(
          create: (_) => DashboardController(),
        ),
        ChangeNotifierProvider<NotificationController>(
          create: (_) => NotificationController(),
        ),
        ChangeNotifierProvider<CompanyController>(
          create: (_) => CompanyController(),
        ),
        ChangeNotifierProvider<ProjectController>(
          create: (_) => ProjectController(),
        ),
        ChangeNotifierProvider<TaskController>(create: (_) => TaskController()),
        ChangeNotifierProvider<ProgressReportController>(
          create: (_) => ProgressReportController(),
        ),
        ChangeNotifierProvider<ProfileController>(
          create: (_) => ProfileController(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SiteRelay',
        theme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        initialRoute: initialRoute,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
