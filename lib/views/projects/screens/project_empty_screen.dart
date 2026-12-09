import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/project_controller.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/project_empty_hero_card.dart';

/// Empty projects onboarding state (`siterelay_project_empty`).
class ProjectEmptyScreen extends StatefulWidget {
  const ProjectEmptyScreen({super.key});

  @override
  State<ProjectEmptyScreen> createState() => _ProjectEmptyScreenState();
}

class _ProjectEmptyScreenState extends State<ProjectEmptyScreen> {
  final TextEditingController _codenameController = TextEditingController();
  bool _quickDrawerOpen = false;

  @override
  void dispose() {
    _codenameController.dispose();
    super.dispose();
  }

  void _initializeQuickProject() {
    final codename = _codenameController.text.trim();
    if (codename.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Enter a project codename first.')),
        );
      return;
    }

    final created = context.read<ProjectController>().createProject(
          name: codename,
          description: 'Quick-initialized project workspace from empty state.',
          startDateLabel: 'Nov 01, 2024',
          endDateLabel: 'Dec 31, 2024',
        );

    _codenameController.clear();
    setState(() => _quickDrawerOpen = false);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Workspace "${created.name}" initialized')),
      );

    Navigator.of(context).pushReplacementNamed(
      AppRoutes.projectOverview,
      arguments: created.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Project Empty State',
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const TelemetryStatusPill(
                          label: 'CLUSTER STATUS: HEALTHY',
                          dotColor: AppColors.tertiary,
                          textColor: AppColors.onSurfaceVariant,
                          backgroundColor: AppColors.surfaceContainerHigh,
                          useMonospace: false,
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                        ),
                        Text(
                          '0/10 WORKSPACES',
                          style: AppTextStyles.dataMono(
                            fontSize: 11,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ProjectEmptyHeroCard(
                      quickDrawerOpen: _quickDrawerOpen,
                      codenameController: _codenameController,
                      onCreateProjectTap: () {
                        setState(() => _quickDrawerOpen = !_quickDrawerOpen);
                      },
                      onCloseQuickDrawer: () {
                        setState(() => _quickDrawerOpen = false);
                      },
                      onInitializeQuickProject: _initializeQuickProject,
                      onOpenFullCreateForm: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.createProject,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ProjectEmptyGuidanceSection(
                      onTemplateGalleryTap: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.createProject,
                        );
                      },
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
