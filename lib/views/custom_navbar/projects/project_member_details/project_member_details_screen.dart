import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';
import '../../../../../utils/lists/app_lists.dart';
import '../../../../../widgets/navigation/app_top_bar.dart';
import 'widgets/project_member_detail_sections.dart';

class ProjectMemberDetailsScreen extends StatefulWidget {
  final String? projectId;
  final String? memberId;

  const ProjectMemberDetailsScreen({super.key, this.projectId, this.memberId});

  @override
  State<ProjectMemberDetailsScreen> createState() =>
      _ProjectMemberDetailsScreenState();
}

class _ProjectMemberDetailsScreenState
    extends State<ProjectMemberDetailsScreen> {
  ProjectModel? _project;
  ProjectMemberPreviewModel? _member;

  @override
  void initState() {
    super.initState();
    _project = _resolveProject();
    _member = _resolveMember(_project);
  }

  ProjectModel? _resolveProject() {
    if (AppLists.projects.isEmpty) return null;
    if (widget.projectId == null) return AppLists.projects.first;
    for (final project in AppLists.projects) {
      if (project.id == widget.projectId) return project;
    }
    return AppLists.projects.first;
  }

  ProjectMemberPreviewModel? _resolveMember(ProjectModel? project) {
    if (project == null || project.members.isEmpty) return null;
    if (widget.memberId != null) {
      for (final member in project.members) {
        if (member.id == widget.memberId) return member;
      }
    }
    return project.members.first;
  }

  Future<void> _copyEmail(BuildContext context, String email) async {
    await Clipboard.setData(ClipboardData(text: email));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Email copied to clipboard')),
      );
  }

  void _openRoleSheet(BuildContext context, ProjectMemberPreviewModel member) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (_) => ProjectMemberRoleSheet(
        currentRole: member.role,
        onApply: (nextRole) {
          final nextBadge = switch (nextRole) {
            ProjectMemberRole.admin => 'Project Manager',
            ProjectMemberRole.worker => 'Worker',
            ProjectMemberRole.client => 'Observer',
          };
          setState(() {
            _member = member.copyWith(role: nextRole, roleBadge: nextBadge);
          });
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('${member.fullName} project role updated'),
              ),
            );
        },
      ),
    );
  }

  Future<void> _confirmRemove(
    BuildContext context,
    ProjectModel project,
    ProjectMemberPreviewModel member,
  ) async {
    final firstName = member.fullName.split(' ').first;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        ),
        icon: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.errorContainer.withValues(alpha: 0.35),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.warning_amber_rounded,
            size: 26,
            color: AppColors.errorSoft,
          ),
        ),
        title: Text(
          'Remove from Project?',
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineSm(),
        ),
        content: Text(
          '${member.fullName} will be unassigned from all ${member.assignedTasksCount} active tasks in ${project.name}. Their company profile remains active.',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: AppColors.onError,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
              ),
              child: Text(
                'Yes, Remove $firstName',
                style: AppTextStyles.labelLg(color: AppColors.primaryWhite),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.surfaceContainerHigh,
                foregroundColor: AppColors.onSurface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
              ),
              child: Text('Cancel', style: AppTextStyles.labelLg()),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${member.fullName} removed from ${project.name}'),
        ),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final project = _project;
    final member = _member;

    if (project == null || member == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Project Member Details', showBackButton: true),
              Expanded(child: Center(child: Text('Member record unavailable'))),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Project Member Details',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xl,
                ),
                child: Column(
                  children: [
                    ProjectMemberProfileCard(
                      member: member,
                      onCopyEmail: () => _copyEmail(context, member.email),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ProjectMemberStatsGrid(member: member),
                    const SizedBox(height: AppSpacing.md),
                    ProjectMemberActivityCard(
                      onViewAll: () {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text('Full member activity feed synced'),
                            ),
                          );
                      },
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    ProjectMemberGovernanceSection(
                      project: project,
                      member: member,
                      onChangeRole: () => _openRoleSheet(context, member),
                      onToggleSuspend: () {
                        final wasSuspended = member.isSuspended;
                        setState(() {
                          _member = member.copyWith(isSuspended: !wasSuspended);
                        });
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                wasSuspended
                                    ? '${member.fullName} project access restored'
                                    : '${member.fullName} project access suspended',
                              ),
                            ),
                          );
                      },
                      onRemove: () => _confirmRemove(context, project, member),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.md,
                AppSpacing.screenMargin,
                AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.94),
                border: Border(
                  top: BorderSide(
                    color: AppColors.outlineVariant.withValues(alpha: 0.2),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: AppSpacing.inputHeight,
                      child: ElevatedButton.icon(
                        onPressed: () => _openRoleSheet(context, member),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.surfaceContainerHigh,
                          foregroundColor: AppColors.onSurface,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusXl,
                            ),
                          ),
                        ),
                        icon: const Icon(
                          Icons.swap_horiz,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        label: Text(
                          'Change Role',
                          style: AppTextStyles.labelLg(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: SizedBox(
                      height: AppSpacing.inputHeight,
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            _confirmRemove(context, project, member),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.errorContainer,
                          foregroundColor: AppColors.onErrorContainer,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusXl,
                            ),
                          ),
                        ),
                        icon: const Icon(
                          Icons.delete_outline,
                          size: 18,
                          color: AppColors.errorSoft,
                        ),
                        label: Text(
                          'Remove',
                          style: AppTextStyles.labelLg(
                            color: AppColors.onErrorContainer,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
