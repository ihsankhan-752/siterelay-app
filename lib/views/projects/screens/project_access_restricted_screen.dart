import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/project_controller.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/project_restricted_widgets.dart';

/// Access-denied gate when user belongs to company but not project (`siterelay_project_access_restricted`).
class ProjectAccessRestrictedScreen extends StatefulWidget {
  final String? projectId;

  const ProjectAccessRestrictedScreen({super.key, this.projectId});

  @override
  State<ProjectAccessRestrictedScreen> createState() =>
      _ProjectAccessRestrictedScreenState();
}

class _ProjectAccessRestrictedScreenState
    extends State<ProjectAccessRestrictedScreen> {
  bool _requestSent = false;

  void _handleRequestAccess(String leadName) {
    if (_requestSent) return;
    setState(() => _requestSent = true);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Request Dispatched: $leadName has been notified via SiteRelay RelayBot.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final projectController = context.watch<ProjectController>();
    final companyShortName = context.select<CompanyController, String>(
      (c) => c.activeCompany.shortName,
    );
    final project = (widget.projectId != null
            ? projectController.getById(widget.projectId!)
            : null) ??
        projectController.selectedProject;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Project Access Restricted',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  children: [
                    RestrictedShieldHero(companyName: companyShortName),
                    const SizedBox(height: AppSpacing.xl),
                    if (project != null) RestrictedScopeCard(project: project),
                    const SizedBox(height: AppSpacing.xl),
                    SizedBox(
                      width: double.infinity,
                      height: AppSpacing.inputHeight,
                      child: ElevatedButton.icon(
                        onPressed: _requestSent
                            ? null
                            : () => _handleRequestAccess(
                                  project?.leadName ?? 'Alex Morgan',
                                ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.surfaceContainerHigh,
                          disabledBackgroundColor:
                              AppColors.surfaceContainerHigh.withValues(
                            alpha: 0.7,
                          ),
                          foregroundColor: AppColors.onSurface,
                          disabledForegroundColor: AppColors.onSurfaceVariant,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusLg,
                            ),
                          ),
                        ),
                        icon: Icon(
                          _requestSent ? Icons.done_all : Icons.mail_outline,
                          size: 20,
                          color: _requestSent
                              ? AppColors.tertiary
                              : AppColors.primary,
                        ),
                        label: Text(
                          _requestSent
                              ? 'Access Request Sent'
                              : 'Request Access from Lead',
                          style: AppTextStyles.labelLg(),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    PrimaryButton(
                      title: 'Back to Projects',
                      leadingIcon: Icons.arrow_back,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      height: AppSpacing.inputHeight,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
