import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
import 'models/project_model.dart';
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
import 'views/profile/screens/about_siterelay_screen.dart';
import 'views/profile/screens/account_deactivation_screen.dart';
import 'views/profile/screens/account_settings_screen.dart';
import 'views/profile/screens/appearance_settings_screen.dart';
import 'views/profile/screens/change_password_screen.dart';
import 'views/profile/screens/edit_profile_screen.dart';
import 'views/profile/screens/help_support_screen.dart';
import 'views/profile/screens/logout_confirmation_modal_screen.dart';
import 'views/profile/screens/personal_information_screen.dart';
import 'views/profile/screens/security_settings_screen.dart';
import 'views/profile/screens/user_profile_screen.dart';
import 'views/progress_reports/screens/create_progress_report_screen.dart';
import 'views/progress_reports/screens/progress_report_details_screen.dart';
import 'views/progress_reports/screens/progress_report_revision_history_screen.dart';
import 'views/progress_reports/screens/progress_reports_list_screen.dart';
import 'views/progress_reports/screens/request_revision_screen.dart';
import 'views/progress_reports/screens/resubmit_revised_report_screen.dart';
import 'views/progress_reports/screens/review_progress_report_screen.dart';
import 'views/progress_reports/screens/submit_report_for_review_screen.dart';
import 'views/projects/screens/add_project_member_screen.dart';
import 'views/projects/screens/create_project_screen.dart';
import 'views/projects/screens/edit_project_screen.dart';
import 'views/projects/screens/project_access_restricted_screen.dart';
import 'views/projects/screens/project_empty_screen.dart';
import 'views/projects/screens/project_member_details_screen.dart';
import 'views/projects/screens/project_members_screen.dart';
import 'views/projects/screens/project_overview_screen.dart';
import 'views/projects/screens/projects_list_screen.dart';
import 'views/tasks/screens/all_tasks_screen.dart';
import 'views/tasks/screens/assign_task_screen.dart';
import 'views/tasks/screens/create_task_screen.dart';
import 'views/tasks/screens/edit_task_screen.dart';
import 'views/tasks/screens/my_tasks_empty_screen.dart';
import 'views/tasks/screens/my_tasks_screen.dart';
import 'views/tasks/screens/project_tasks_empty_screen.dart';
import 'views/tasks/screens/task_details_screen.dart';
import 'views/tasks/screens/task_filters_modal_screen.dart';
import 'views/tasks/screens/update_task_status_modal_screen.dart';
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
        ChangeNotifierProvider<TaskController>(
          create: (_) => TaskController(),
        ),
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
            case AppRoutes.projectMembers:
              return MaterialPageRoute<void>(
                builder: (_) => ProjectMembersScreen(
                  projectId: settings.arguments as String?,
                ),
              );
            case AppRoutes.addProjectMember:
              return MaterialPageRoute<void>(
                builder: (_) => AddProjectMemberScreen(
                  projectId: settings.arguments as String?,
                ),
              );
            case AppRoutes.projectMemberDetails:
              final args = settings.arguments as ProjectMemberRouteArgs?;
              return MaterialPageRoute<void>(
                builder: (_) => ProjectMemberDetailsScreen(
                  projectId: args?.projectId,
                  memberId: args?.memberId,
                ),
              );
            case AppRoutes.projectAccessRestricted:
              return MaterialPageRoute<void>(
                builder: (_) => ProjectAccessRestrictedScreen(
                  projectId: settings.arguments as String?,
                ),
              );
            case AppRoutes.allTasks:
              return MaterialPageRoute<void>(
                builder: (_) => const AllTasksScreen(showBackButton: true),
              );
            case AppRoutes.myTasks:
              return MaterialPageRoute<void>(
                builder: (_) => const MyTasksScreen(),
              );
            case AppRoutes.myTasksEmpty:
              return MaterialPageRoute<void>(
                builder: (_) => const MyTasksEmptyScreen(),
              );
            case AppRoutes.projectTasksEmpty:
              return MaterialPageRoute<void>(
                builder: (_) => ProjectTasksEmptyScreen(
                  projectId: settings.arguments as String?,
                ),
              );
            case AppRoutes.taskDetails:
              return MaterialPageRoute<void>(
                builder: (_) => TaskDetailsScreen(
                  taskId: settings.arguments as String?,
                ),
              );
            case AppRoutes.createTask:
              return MaterialPageRoute<void>(
                builder: (_) => CreateTaskScreen(
                  initialProjectId: settings.arguments as String?,
                ),
              );
            case AppRoutes.editTask:
              return MaterialPageRoute<void>(
                builder: (_) => EditTaskScreen(
                  taskId: settings.arguments as String?,
                ),
              );
            case AppRoutes.assignTask:
              return MaterialPageRoute<void>(
                builder: (_) => AssignTaskScreen(
                  taskId: settings.arguments as String?,
                ),
              );
            case AppRoutes.taskFilters:
              return MaterialPageRoute<void>(
                builder: (_) => const TaskFiltersModalScreen(),
              );
            case AppRoutes.updateTaskStatus:
              return MaterialPageRoute<void>(
                builder: (_) => UpdateTaskStatusModalScreen(
                  taskId: settings.arguments as String?,
                ),
              );
            case AppRoutes.progressReports:
              return MaterialPageRoute<void>(
                builder: (_) => ProgressReportsListScreen(
                  initialProjectId: settings.arguments as String?,
                ),
              );
            case AppRoutes.progressReportDetails:
              return MaterialPageRoute<void>(
                builder: (_) => ProgressReportDetailsScreen(
                  reportId: settings.arguments as String?,
                ),
              );
            case AppRoutes.createProgressReport:
              final args = settings.arguments;
              final parsed = args is CreateProgressReportArgs
                  ? args
                  : CreateProgressReportArgs(
                      initialProjectId: args as String?,
                    );
              return MaterialPageRoute<void>(
                builder: (_) => CreateProgressReportScreen(
                  initialProjectId: parsed.initialProjectId,
                  draftReportId: parsed.draftReportId,
                ),
              );
            case AppRoutes.submitReportForReview:
              return MaterialPageRoute<void>(
                builder: (_) => SubmitReportForReviewScreen(
                  reportId: settings.arguments as String?,
                ),
              );
            case AppRoutes.reviewProgressReport:
              return MaterialPageRoute<void>(
                builder: (_) => ReviewProgressReportScreen(
                  reportId: settings.arguments as String?,
                ),
              );
            case AppRoutes.requestRevision:
              return MaterialPageRoute<void>(
                builder: (_) => RequestRevisionScreen(
                  reportId: settings.arguments as String?,
                ),
              );
            case AppRoutes.resubmitRevisedReport:
              return MaterialPageRoute<void>(
                builder: (_) => ResubmitRevisedReportScreen(
                  reportId: settings.arguments as String?,
                ),
              );
            case AppRoutes.progressReportRevisionHistory:
              return MaterialPageRoute<void>(
                builder: (_) => ProgressReportRevisionHistoryScreen(
                  reportId: settings.arguments as String?,
                ),
              );
            case AppRoutes.userProfile:
              return MaterialPageRoute<void>(
                builder: (_) => const UserProfileScreen(showBackButton: true),
              );
            case AppRoutes.editProfile:
              return MaterialPageRoute<void>(
                builder: (_) => const EditProfileScreen(),
              );
            case AppRoutes.personalInformation:
              return MaterialPageRoute<void>(
                builder: (_) => const PersonalInformationScreen(),
              );
            case AppRoutes.accountSettings:
              return MaterialPageRoute<void>(
                builder: (_) => const AccountSettingsScreen(),
              );
            case AppRoutes.appearanceSettings:
              return MaterialPageRoute<void>(
                builder: (_) => const AppearanceSettingsScreen(),
              );
            case AppRoutes.securitySettings:
              return MaterialPageRoute<void>(
                builder: (_) => const SecuritySettingsScreen(),
              );
            case AppRoutes.changePassword:
              return MaterialPageRoute<void>(
                builder: (_) => const ChangePasswordScreen(),
              );
            case AppRoutes.helpSupport:
              return MaterialPageRoute<void>(
                builder: (_) => const HelpSupportScreen(),
              );
            case AppRoutes.aboutSiteRelay:
              return MaterialPageRoute<void>(
                builder: (_) => const AboutSiteRelayScreen(),
              );
            case AppRoutes.accountDeactivation:
              return MaterialPageRoute<void>(
                builder: (_) => const AccountDeactivationScreen(),
              );
            case AppRoutes.logoutConfirmation:
              return MaterialPageRoute<void>(
                builder: (_) => const LogoutConfirmationModalScreen(),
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
