import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/buttons/secondary_button.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../../../../widgets/text_fields/search_text_field_add_project_members.dart';
import '../widgets/add_project_member_widgets.dart';
import 'widgets/submit_assignment_ftn.dart';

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

  ProjectModel? _resolveProject() {
    if (AppLists.projects.isEmpty) return null;
    if (widget.projectId == null) return AppLists.projects.first;
    for (final project in AppLists.projects) {
      if (project.id == widget.projectId) return project;
    }
    return AppLists.projects.first;
  }

  List<EligibleCompanyMember> _filteredCandidates() {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return AppLists.eligibleCompanyMembers;
    return AppLists.eligibleCompanyMembers.where((candidate) {
      return candidate.fullName.toLowerCase().contains(query) ||
          candidate.email.toLowerCase().contains(query) ||
          candidate.companyRoleSubtitle.toLowerCase().contains(query);
    }).toList();
  }

  ProjectMemberPreviewModel? _existingMemberFor(
    ProjectModel project,
    String email,
  ) {
    final normalized = email.toLowerCase();
    for (final member in project.members) {
      if (member.email.toLowerCase() == normalized) {
        return member;
      }
    }
    return null;
  }

  void _onSearchChanged(String value) {
    setState(() => _searchQuery = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _selectRole(ProjectMemberRole role) {
    setState(() => _selectedRole = role);
  }

  void _selectWorkerRole() => _selectRole(ProjectMemberRole.worker);

  void _selectClientRole() => _selectRole(ProjectMemberRole.client);

  void _selectAdminRole() => _selectRole(ProjectMemberRole.admin);

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _openCompanyMembers() {
    Navigator.of(context).pushNamed(AppRoutes.companyMembers);
  }

  void _handleSubmit(
    ProjectModel project,
    List<EligibleCompanyMember> candidates,
  ) {
    final existingEmails = project.members
        .map((m) => m.email.toLowerCase())
        .toSet();
    submitAssignment(
      context: context,
      selectedIds: _selectedIds,
      selectedRole: _selectedRole,
      candidates: candidates,
      existingEmails: existingEmails,
    );
  }

  void _cancel() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final project = _resolveProject();
    final companyShortName = AppLists.companies.isNotEmpty
        ? AppLists.companies.first.shortName
        : 'Acme Corp';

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

    final candidates = _filteredCandidates();
    final availableCount = candidates
        .where((c) => _existingMemberFor(project, c.email) == null)
        .length;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Add Project Member', showBackButton: true),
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
                  SearchTextFieldAddProjectMember(
                    searchQuery: _searchQuery,
                    searchController: _searchController,
                    onChanged: _onSearchChanged,
                    onClear: _clearSearch,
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
                    onTap: _selectWorkerRole,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ProjectRoleOptionCard(
                    title: 'Client',
                    icon: Icons.visibility_outlined,
                    iconColor: AppColors.outline,
                    description:
                        'Read-only access to milestones, task summaries, and release notes without edit capabilities.',
                    isSelected: _selectedRole == ProjectMemberRole.client,
                    onTap: _selectClientRole,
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
                    onTap: _selectAdminRole,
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
                    final existing = _existingMemberFor(
                      project,
                      candidate.email,
                    );
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: EligibleMemberSelectTile(
                        candidate: candidate,
                        isSelected: _selectedIds.contains(candidate.id),
                        alreadyInProject: existing != null,
                        existingProjectRoleTitle: existing?.projectRoleTitle,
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
                                onTap: _openCompanyMembers,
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
                    onPressed: () => _handleSubmit(project, candidates),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SecondaryButton(
                    title: 'Cancel',
                    backgroundColor: AppColors.transparent,
                    foregroundColor: AppColors.onSurfaceVariant,
                    onPressed: _cancel,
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
