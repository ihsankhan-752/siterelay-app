import 'package:flutter/material.dart';

import '../constants/app_routes.dart';
import '../models/company_model.dart';
import '../models/project_model.dart';
import '../views/auth/login/login_screen.dart';
import '../views/auth/registration/registration_screen.dart';
import '../views/companies/company_empty_states/company_empty_states_screen.dart';
import '../views/companies/company_members/company_members_screen.dart';
import '../views/companies/company_overview/company_overview_screen.dart';
import '../views/companies/company_selector/company_selector_screen.dart';
import '../views/companies/create_company/create_company_screen.dart';
import '../views/companies/edit_company/edit_company_screen.dart';
import '../views/companies/invite_member/invite_member_screen.dart';
import '../views/companies/member_details/member_details_screen.dart';
import '../views/companies/pending_invitations/pending_invitations_screen.dart';
import '../views/custom_navbar/custom_navbar.dart';
import '../views/custom_navbar/profile/about_siterelay/about_siterelay_screen.dart';
import '../views/custom_navbar/profile/account_deactivation/account_deactivation_screen.dart';
import '../views/custom_navbar/profile/account_settings/account_settings_screen.dart';
import '../views/custom_navbar/profile/appearance_settings/appearance_settings_screen.dart';
import '../views/custom_navbar/profile/change_password/change_password_screen.dart';
import '../views/custom_navbar/profile/edit_profile/edit_profile_screen.dart';
import '../views/custom_navbar/profile/help_support/help_support_screen.dart';
import '../views/custom_navbar/profile/logout_confirmation/logout_confirmation_modal_screen.dart';
import '../views/custom_navbar/profile/personal_information/personal_information_screen.dart';
import '../views/custom_navbar/profile/security_settings/security_settings_screen.dart';
import '../views/custom_navbar/profile/user_profile/user_profile_screen.dart';
import '../views/custom_navbar/projects/create_project/create_project_screen.dart';
import '../views/custom_navbar/projects/edit_project/edit_project_screen.dart';
import '../views/custom_navbar/projects/project_access_restricted/project_access_restricted_screen.dart';
import '../views/custom_navbar/projects/project_empty/project_empty_screen.dart';
import '../views/custom_navbar/projects/project_member_details/project_member_details_screen.dart';
import '../views/custom_navbar/projects/project_members/add_project_member_screen.dart';
import '../views/custom_navbar/projects/project_members/project_members_screen.dart';
import '../views/custom_navbar/projects/project_overview/project_overview_screen.dart';
import '../views/custom_navbar/projects/projects_main/projects_main_screen.dart';
import '../views/custom_navbar/tasks/all_tasks/all_tasks_screen.dart';
import '../views/custom_navbar/tasks/assign_task/assign_task_screen.dart';
import '../views/custom_navbar/tasks/create_task/create_task_screen.dart';
import '../views/custom_navbar/tasks/edit_task/edit_task_screen.dart';
import '../views/custom_navbar/tasks/my_tasks/my_tasks_screen.dart';
import '../views/custom_navbar/tasks/my_tasks_empty/my_tasks_empty_screen.dart';
import '../views/custom_navbar/tasks/project_tasks_empty/project_tasks_empty_screen.dart';
import '../views/custom_navbar/tasks/task_details/task_details_screen.dart';
import '../views/custom_navbar/tasks/task_filters/task_filters_modal_screen.dart';
import '../views/custom_navbar/tasks/update_task_status/update_task_status_modal_screen.dart';
import '../views/intro/onboarding/onboarding_screen.dart';
import '../views/intro/splash/splash_screen.dart';
import '../views/intro/welcome/welcome_screen.dart';
import '../views/notifications/notification_preferences/notification_preferences_screen.dart';
import '../views/notifications/notifications_empty/notifications_empty_screen.dart';
import '../views/notifications/notifications_list/notifications_screen.dart';
import '../views/progress_reports/create_progress_report/create_progress_report_screen.dart';
import '../views/progress_reports/progress_report_details/progress_report_details_screen.dart';
import '../views/progress_reports/progress_report_revision_history/progress_report_revision_history_screen.dart';
import '../views/progress_reports/progress_reports_list/progress_reports_list_screen.dart';
import '../views/progress_reports/request_revision/request_revision_screen.dart';
import '../views/progress_reports/resubmit_revised_report/resubmit_revised_report_screen.dart';
import '../views/progress_reports/review_progress_report/review_progress_report_screen.dart';
import '../views/progress_reports/submit_report_for_review/submit_report_for_review_screen.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    debugPrint('ROUTE: ${settings.name} | ARGUMENTS: ${settings.arguments}');
    switch (settings.name) {
      case AppRoutes.splash:
        return _buildRoute(const SplashScreen());

      case AppRoutes.welcome:
        return _buildRoute(const WelcomeScreen());

      case AppRoutes.onboarding:
        return _buildRoute(const OnboardingScreen());

      case AppRoutes.login:
        return _buildRoute(const LoginScreen());

      case AppRoutes.register:
        return _buildRoute(const RegistrationScreen());

      case AppRoutes.mainShell:
        return _buildRoute(
          CustomNavBar(initialIndex: (settings.arguments as int?) ?? 0),
        );

      case AppRoutes.notifications:
        return _buildRoute(const NotificationsScreen());

      case AppRoutes.notificationsEmpty:
        return _buildRoute(const NotificationsEmptyScreen());

      case AppRoutes.notificationPreferences:
        return _buildRoute(const NotificationPreferencesScreen());

      case AppRoutes.companySelector:
        return _buildRoute(const CompanySelectorScreen());

      case AppRoutes.companyOverview:
        return MaterialPageRoute(
          builder: (_) => const CompanyOverviewScreen(),
          settings: settings,
        );

      case AppRoutes.companyEmptyStates:
        return _buildRoute(const CompanyEmptyStatesScreen());

      case AppRoutes.createCompany:
        return _buildRoute(const CreateCompanyScreen());

      case AppRoutes.editCompany:
        return MaterialPageRoute(
          builder: (_) => const EditCompanyScreen(),
          settings: settings,
        );

      case AppRoutes.companyMembers:
        return MaterialPageRoute(
          builder: (_) => const CompanyMembersScreen(),
          settings: settings,
        );

      case AppRoutes.inviteMember:
        return _buildRoute(
          InviteMemberScreen(
            company: settings.arguments as CompanyBackEndModel,
          ),
        );

      case AppRoutes.memberDetails:
        return _buildRoute(
          MemberDetailsScreen(memberId: settings.arguments as String?),
        );

      case AppRoutes.pendingInvitations:
        return _buildRoute(const PendingInvitationsScreen());

      case AppRoutes.projectsList:
        return _buildRoute(const ProjectMainScreen(showBackButton: true));

      case AppRoutes.projectOverview:
        return _buildRoute(
          ProjectOverviewScreen(projectId: settings.arguments as String?),
        );

      case AppRoutes.projectEmpty:
        return _buildRoute(const ProjectEmptyScreen());

      case AppRoutes.createProject:
        return _buildRoute(const CreateProjectScreen());

      case AppRoutes.editProject:
        return _buildRoute(
          EditProjectScreen(projectId: settings.arguments as String?),
        );

      case AppRoutes.projectMembers:
        return _buildRoute(
          ProjectMembersScreen(projectId: settings.arguments as String?),
        );

      case AppRoutes.addProjectMember:
        return _buildRoute(
          AddProjectMemberScreen(projectId: settings.arguments as String?),
        );

      case AppRoutes.projectMemberDetails:
        final args = settings.arguments as ProjectMemberRouteArgs?;

        return _buildRoute(
          ProjectMemberDetailsScreen(
            projectId: args?.projectId,
            memberId: args?.memberId,
          ),
        );

      case AppRoutes.projectAccessRestricted:
        return _buildRoute(
          ProjectAccessRestrictedScreen(
            projectId: settings.arguments as String?,
          ),
        );

      case AppRoutes.allTasks:
        return _buildRoute(const AllTasksScreen(showBackButton: true));

      case AppRoutes.myTasks:
        return _buildRoute(const MyTasksScreen());

      case AppRoutes.myTasksEmpty:
        return _buildRoute(const MyTasksEmptyScreen());

      case AppRoutes.projectTasksEmpty:
        return _buildRoute(
          ProjectTasksEmptyScreen(projectId: settings.arguments as String?),
        );

      case AppRoutes.taskDetails:
        return _buildRoute(
          TaskDetailsScreen(taskId: settings.arguments as String?),
        );

      case AppRoutes.createTask:
        return _buildRoute(
          CreateTaskScreen(initialProjectId: settings.arguments as String?),
        );

      case AppRoutes.editTask:
        return _buildRoute(
          EditTaskScreen(taskId: settings.arguments as String?),
        );

      case AppRoutes.assignTask:
        return _buildRoute(
          AssignTaskScreen(taskId: settings.arguments as String?),
        );

      case AppRoutes.taskFilters:
        return _buildRoute(const TaskFiltersModalScreen());

      case AppRoutes.updateTaskStatus:
        return _buildRoute(
          UpdateTaskStatusModalScreen(taskId: settings.arguments as String?),
        );

      case AppRoutes.progressReports:
        return _buildRoute(
          ProgressReportsListScreen(
            initialProjectId: settings.arguments as String?,
          ),
        );

      case AppRoutes.progressReportDetails:
        return _buildRoute(
          ProgressReportDetailsScreen(reportId: settings.arguments as String?),
        );

      case AppRoutes.createProgressReport:
        final args = settings.arguments;

        final parsed = args is CreateProgressReportArgs
            ? args
            : CreateProgressReportArgs(initialProjectId: args as String?);

        return _buildRoute(
          CreateProgressReportScreen(
            initialProjectId: parsed.initialProjectId,
            draftReportId: parsed.draftReportId,
          ),
        );

      case AppRoutes.submitReportForReview:
        return _buildRoute(
          SubmitReportForReviewScreen(reportId: settings.arguments as String?),
        );

      case AppRoutes.reviewProgressReport:
        return _buildRoute(
          ReviewProgressReportScreen(reportId: settings.arguments as String?),
        );

      case AppRoutes.requestRevision:
        return _buildRoute(
          RequestRevisionScreen(reportId: settings.arguments as String?),
        );

      case AppRoutes.resubmitRevisedReport:
        return _buildRoute(
          ResubmitRevisedReportScreen(reportId: settings.arguments as String?),
        );

      case AppRoutes.progressReportRevisionHistory:
        return _buildRoute(
          ProgressReportRevisionHistoryScreen(
            reportId: settings.arguments as String?,
          ),
        );

      case AppRoutes.userProfile:
        return _buildRoute(const UserProfileScreen(showBackButton: true));

      case AppRoutes.editProfile:
        return _buildRoute(const EditProfileScreen());

      case AppRoutes.personalInformation:
        return _buildRoute(const PersonalInformationScreen());

      case AppRoutes.accountSettings:
        return _buildRoute(const AccountSettingsScreen());

      case AppRoutes.appearanceSettings:
        return _buildRoute(const AppearanceSettingsScreen());

      case AppRoutes.securitySettings:
        return _buildRoute(const SecuritySettingsScreen());

      case AppRoutes.changePassword:
        return _buildRoute(const ChangePasswordScreen());

      case AppRoutes.helpSupport:
        return _buildRoute(const HelpSupportScreen());

      case AppRoutes.aboutSiteRelay:
        return _buildRoute(const AboutSiteRelayScreen());

      case AppRoutes.accountDeactivation:
        return _buildRoute(const AccountDeactivationScreen());

      case AppRoutes.logoutConfirmation:
        return _buildRoute(const LogoutConfirmationModalScreen());

      default:
        return _buildRoute(const SplashScreen());
    }
  }

  static MaterialPageRoute<void> _buildRoute(Widget screen) {
    return MaterialPageRoute<void>(builder: (_) => screen);
  }
}
