import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/config/app_router.dart';
import 'package:siterelay/controllers/company_controller.dart';
import 'package:siterelay/services/api_services.dart';
import 'package:siterelay/services/auth_services.dart';
import 'package:siterelay/services/company_services.dart';
import 'package:siterelay/services/invitation_services.dart';
import 'package:siterelay/services/token_services.dart';

import 'constants/app_routes.dart';
import 'constants/app_theme.dart';
import 'controllers/auth_controller.dart';
import 'controllers/invitation_controller.dart';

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
        Provider(create: (_) => ApiService()),
        Provider(create: (_) => TokenService()),

        Provider(create: (context) => AuthServices(context.read<ApiService>())),
        Provider(
          create: (context) => CompanyServices(context.read<ApiService>()),
        ),
        Provider(
          create: (context) => InvitationServices(context.read<ApiService>()),
        ),

        ChangeNotifierProvider(
          create: (context) => AuthController(
            context.read<TokenService>(),
            context.read<AuthServices>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => CompanyController(
            context.read<CompanyServices>(),
            context.read<TokenService>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => InvitationController(
            context.read<InvitationServices>(),
            context.read<TokenService>(),
          ),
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
