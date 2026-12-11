import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/project_controller.dart';
import '../../../models/project_model.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/add_project_member_widgets.dart';

/// Assign company members to a project (`siterelay_add_project_member`).
class AddProjectMemberScreen extends StatefulWidget {
  final String? projectId;

  const AddProjectMemberScreen({super.key, this.projectId});

  @override
  State<AddProjectMemberScreen> createState() => _AddProjectMemberScreenState();
}

class _AddProjectMemberScreenState extends State<AddProjectMemberScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _selectedIds = {'ecm-mc'};
  ProjectMemberRole _selectedRole = ProjectMemberRole.worker;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _submitAssignment(
    BuildContext context,
    ProjectController controller,
    ProjectModel project,
    List<EligibleCompanyMember> candidates,
  ) {
    final chosen = candidates
        .where(
          (c) =>
              _selectedIds.contains(c.id) &&
              !controller.isMemberInProject(project.id, c.email),
        )
        .toList();

    if (chosen.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Select at least one eligible company member.'),
          ),
        );
      return;
    }

    controller.addMembersToProject(
      projectId: project.id,
      selected: chosen,
      role: _selectedRole,
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Added ${chosen.length} ${chosen.length == 1 ? 'member' : 'members'} to ${project.name}',
          ),
        ),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProjectController>();
    final companyShortName = context.select<CompanyController, String>(
      (c) => c.activeCompany.shortName,
    );
    final project = (widget.projectId != null
            ? controller.getById(widget.projectId!)
            : null) ??
        controller.selectedProject;

    if (project == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Add Project Member', showBackButton: true),
              Expanded(child: Center(child: Text('No project selected'))),
            ],
          ),
        ),
      );
    }

    final candidates = controller.getEligibleCandidates(
      project.id,
      _searchQuery,
    );
    final availableCount = candidates
        .where((c) => !controller.isMemberInProject(project.id, c.email))
        .length;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Add Project Member',
              showBackButton: true,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: AppColors.tertiary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'PROJECT ASSIGNMENT • ${project.name.toUpperCase()}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.dataMono(
                            fontSize: 10,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('Add Project Member', style: AppTextStyles.headlineMd()),
                  const SizedBox(height: 4),
                  Text(
                    'Assign verified $companyShortName members to this project team with tailored execution permissions.',
                    style: AppTextStyles.bodyMd(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    style: AppTextStyles.bodyMd(),
                    decoration: InputDecoration(
                      hintText: 'Search company members by name or email...',
                      hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
                      filled: true,
                      fillColor: AppColors.surfaceContainer,
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 20,
                        color: AppColors.outline,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              icon: const Icon(
                                Icons.close,
                                size: 18,
                                color: AppColors.outline,
                              ),
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: AppTextStyles.labelLg(),
                          children: const [
                            TextSpan(text: 'Select Project Role '),
                            TextSpan(
                              text: '*',
                              style: TextStyle(color: AppColors.errorSoft),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '3 TIERS AVAILABLE',
                        style: AppTextStyles.dataMono(
                          fontSize: 10,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ProjectRoleOptionCard(
                    title: 'Worker',
                    badgeLabel: 'Recommended',
                    isRecommended: true,
                    icon: Icons.engineering_outlined,
                    iconColor: AppColors.primary,
                    description:
                        'Can view project tasks, update assigned work, log telemetry relays, and leave comments.',
                    isSelected: _selectedRole == ProjectMemberRole.worker,
                    onTap: () {
                      setState(() => _selectedRole = ProjectMemberRole.worker);
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ProjectRoleOptionCard(
                    title: 'Client',
                    icon: Icons.visibility_outlined,
                    iconColor: AppColors.outline,
                    description:
                        'Read-only access to milestones, task summaries, and release notes without edit capabilities.',
                    isSelected: _selectedRole == ProjectMemberRole.client,
                    onTap: () {
                      setState(() => _selectedRole = ProjectMemberRole.client);
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ProjectRoleOptionCard(
                    title: 'Project Manager',
                    badgeLabel: 'Elevated',
                    icon: Icons.admin_panel_settings_outlined,
                    iconColor: AppColors.tertiary,
                    description:
                        'Full project administration: manage sprint milestones, assign tasks, and invite/remove members.',
                    extraNote: 'Requires Admin / PM clearance',
                    isSelected: _selectedRole == ProjectMemberRole.admin,
                    onTap: () {
                      setState(() => _selectedRole = ProjectMemberRole.admin);
                    },
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Eligible Company Members',
                            style: AppTextStyles.labelLg(),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              '$availableCount Available',
                              style: AppTextStyles.dataMono(
                                fontSize: 10,
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '$companyShortName Org',
                        style: AppTextStyles.dataMono(
                          fontSize: 10,
                          color: AppColors.outline,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ...candidates.map((candidate) {
                    final alreadyInProject = controller.isMemberInProject(
                      project.id,
                      candidate.email,
                    );
                    final existingRole = controller.roleTitleInProject(
                      project.id,
                      candidate.email,
                    );
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: EligibleMemberSelectTile(
                        candidate: candidate,
                        isSelected: _selectedIds.contains(candidate.id),
                        alreadyInProject: alreadyInProject,
                        existingProjectRoleTitle: existingRole,
                        onTap: () => _toggleSelection(candidate.id),
                      ),
                    );
                  }),
                  const SizedBox(height: AppSpacing.lg),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusLg,
                            ),
                          ),
                          child: const Icon(
                            Icons.info_outline,
                            size: 18,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Company Directory Policy',
                                style: AppTextStyles.labelMd(
                                  color: AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Only active $companyShortName members appear here. To invite external teammates, first add them via Company Management.',
                                style: AppTextStyles.bodySm(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 4),
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).pushNamed(
                                    AppRoutes.companyMembers,
                                  );
                                },
                                child: Text(
                                  'Open Company Members →',
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  PrimaryButton(
                    title: 'Add Member to Project',
                    leadingIcon: Icons.person_add_outlined,
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.onPrimaryContainer,
                    height: AppSpacing.inputHeight,
                    onPressed: () => _submitAssignment(
                      context,
                      controller,
                      project,
                      candidates,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SecondaryButton(
                    title: 'Cancel',
                    backgroundColor: AppColors.transparent,
                    foregroundColor: AppColors.onSurfaceVariant,
                    onPressed: () => Navigator.of(context).pop(),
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
