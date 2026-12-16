import 'package:flutter/material.dart';
import 'package:siterelay/config/app_router.dart';

import 'constants/app_routes.dart';
import 'constants/app_theme.dart';

void main() {
  runApp(const SiteRelayApp());
}

class SiteRelayApp extends StatelessWidget {
  final String initialRoute;

  const SiteRelayApp({super.key, this.initialRoute = AppRoutes.splash});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SiteRelay',
      theme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      initialRoute: initialRoute,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
