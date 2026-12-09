import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'constants/app_routes.dart';
import 'constants/app_theme.dart';
import 'controllers/auth_controller.dart';
import 'controllers/company_controller.dart';
import 'controllers/dashboard_controller.dart';
import 'controllers/navigation_controller.dart';
import 'controllers/notification_controller.dart';
import 'controllers/project_controller.dart';
import 'views/auth/screens/login_screen.dart';
import 'views/auth/screens/onboarding_screen.dart';
import 'views/auth/screens/registration_screen.dart';
import 'views/auth/screens/splash_screen.dart';
import 'views/auth/screens/welcome_screen.dart';
import 'views/companies/screens/company_empty_states_screen.dart';
import 'views/companies/screens/company_members_screen.dart';
import 'views/companies/screens/company_overview_screen.dart';
import 'views/companies/screens/company_selector_screen.dart';
import 'views/companies/screens/create_company_screen.dart';
import 'views/companies/screens/edit_company_screen.dart';
import 'views/companies/screens/invite_member_screen.dart';
import 'views/companies/screens/member_details_screen.dart';
import 'views/companies/screens/pending_invitations_screen.dart';
import 'views/notifications/screens/notification_details_screen.dart';
import 'views/notifications/screens/notification_preferences_screen.dart';
import 'views/notifications/screens/notifications_empty_screen.dart';
import 'views/notifications/screens/notifications_screen.dart';
import 'views/projects/screens/create_project_screen.dart';
import 'views/projects/screens/edit_project_screen.dart';
import 'views/projects/screens/project_empty_screen.dart';
import 'views/projects/screens/project_overview_screen.dart';
import 'views/projects/screens/projects_list_screen.dart';
import 'widgets/navigation/main_bottom_nav_shell.dart';

void main() {
  runApp(const SiteRelayApp());
}

/// Root widget configuring global Obsidian Telemetry theme, providers, and routes.
class SiteRelayApp extends StatelessWidget {
  final String initialRoute;

  const SiteRelayApp({
    super.key,
    this.initialRoute = AppRoutes.splash,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthController>(
          create: (_) => AuthController(),
        ),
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
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SiteRelay',
        theme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        initialRoute: initialRoute,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppRoutes.splash:
              return MaterialPageRoute<void>(
                builder: (_) => const SplashScreen(),
              );
            case AppRoutes.welcome:
              return MaterialPageRoute<void>(
                builder: (_) => const WelcomeScreen(),
              );
            case AppRoutes.onboarding:
              return MaterialPageRoute<void>(
                builder: (_) => const OnboardingScreen(),
              );
            case AppRoutes.login:
              return MaterialPageRoute<void>(
                builder: (_) => const LoginScreen(),
              );
            case AppRoutes.register:
              return MaterialPageRoute<void>(
                builder: (_) => const RegistrationScreen(),
              );
            case AppRoutes.mainShell:
              return MaterialPageRoute<void>(
                builder: (_) => const MainBottomNavShell(),
              );
            case AppRoutes.notifications:
              return MaterialPageRoute<void>(
                builder: (_) => const NotificationsScreen(),
              );
            case AppRoutes.notificationsEmpty:
              return MaterialPageRoute<void>(
                builder: (_) => const NotificationsEmptyScreen(),
              );
            case AppRoutes.notificationDetails:
              final id = settings.arguments as String?;
              return MaterialPageRoute<void>(
                builder: (_) => NotificationDetailsScreen(notificationId: id),
              );
            case AppRoutes.notificationPreferences:
              return MaterialPageRoute<void>(
                builder: (_) => const NotificationPreferencesScreen(),
              );
            case AppRoutes.companySelector:
              return MaterialPageRoute<void>(
                builder: (_) => const CompanySelectorScreen(),
              );
            case AppRoutes.companyOverview:
              return MaterialPageRoute<void>(
                builder: (_) => const CompanyOverviewScreen(),
              );
            case AppRoutes.companyEmptyStates:
              return MaterialPageRoute<void>(
                builder: (_) => const CompanyEmptyStatesScreen(),
              );
            case AppRoutes.createCompany:
              return MaterialPageRoute<void>(
                builder: (_) => const CreateCompanyScreen(),
              );
            case AppRoutes.editCompany:
              return MaterialPageRoute<void>(
                builder: (_) => const EditCompanyScreen(),
              );
            case AppRoutes.companyMembers:
              return MaterialPageRoute<void>(
                builder: (_) => const CompanyMembersScreen(),
              );
            case AppRoutes.inviteMember:
              return MaterialPageRoute<void>(
                builder: (_) => const InviteMemberScreen(),
              );
            case AppRoutes.memberDetails:
              return MaterialPageRoute<void>(
                builder: (_) => MemberDetailsScreen(
                  memberId: settings.arguments as String?,
                ),
              );
            case AppRoutes.pendingInvitations:
              return MaterialPageRoute<void>(
                builder: (_) => const PendingInvitationsScreen(),
              );
            case AppRoutes.projectsList:
              return MaterialPageRoute<void>(
                builder: (_) => const ProjectsListScreen(showBackButton: true),
              );
            case AppRoutes.projectOverview:
              return MaterialPageRoute<void>(
                builder: (_) => ProjectOverviewScreen(
                  projectId: settings.arguments as String?,
                ),
              );
            case AppRoutes.projectEmpty:
              return MaterialPageRoute<void>(
                builder: (_) => const ProjectEmptyScreen(),
              );
            case AppRoutes.createProject:
              return MaterialPageRoute<void>(
                builder: (_) => const CreateProjectScreen(),
              );
            case AppRoutes.editProject:
              return MaterialPageRoute<void>(
                builder: (_) => EditProjectScreen(
                  projectId: settings.arguments as String?,
                ),
              );
            default:
              return MaterialPageRoute<void>(
                builder: (_) => const SplashScreen(),
              );
          }
        },
      ),
    );
  }
}
