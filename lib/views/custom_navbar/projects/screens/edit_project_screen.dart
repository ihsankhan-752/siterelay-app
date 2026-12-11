import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/project_controller.dart';
import '../../../models/project_model.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/project_form_fields.dart';
import '../widgets/project_lifecycle_selector.dart';

/// Edit existing project metadata, lifecycle phase, and danger zone (`siterelay_edit_project`).
class EditProjectScreen extends StatefulWidget {
  final String? projectId;

  const EditProjectScreen({super.key, this.projectId});

  @override
  State<EditProjectScreen> createState() => _EditProjectScreenState();
}

class _EditProjectScreenState extends State<EditProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  late final TextEditingController _startDateController;
  late final TextEditingController _endDateController;
  late ProjectLifecycleStatus _selectedStatus;
  late bool _hasCustomBanner;
  late String _targetProjectId;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final controller = context.read<ProjectController>();
    final project = (widget.projectId != null
            ? controller.getById(widget.projectId!)
            : null) ??
        controller.selectedProject;

    _targetProjectId = project?.id ?? '';
    _nameController = TextEditingController(text: project?.name ?? '');
    _descController = TextEditingController(text: project?.description ?? '');
    _startDateController = TextEditingController(
      text: project?.startDateLabel ?? 'Oct 01, 2024',
    );
    _endDateController = TextEditingController(
      text: project?.endDateLabel ?? 'Nov 30, 2024',
    );
    _selectedStatus = project?.status ?? ProjectLifecycleStatus.active;
    _hasCustomBanner = project?.hasCustomBanner ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(TextEditingController target, DateTime initial) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null && mounted) {
      setState(() => target.text = formatProjectDate(picked));
    }
  }

  Future<void> _saveChanges() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSaving = true);

    context.read<ProjectController>().updateProject(
          projectId: _targetProjectId,
          name: _nameController.text,
          description: _descController.text,
          startDateLabel: _startDateController.text,
          endDateLabel: _endDateController.text,
          status: _selectedStatus,
          hasCustomBanner: _hasCustomBanner,
        );

    if (!mounted) return;
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Changes synchronized to project')),
      );
    Navigator.of(context).pop();
  }

  Future<void> _confirmArchive(ProjectModel project) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text('Archive Project?', style: AppTextStyles.headlineSm()),
        content: Text(
          'Confirm archiving ${project.code}? The project will switch to read-only status for all members.',
          style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLg(color: AppColors.onSurfaceVariant),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.errorSoft,
              foregroundColor: AppColors.onError,
            ),
            child: Text(
              'Archive',
              style: AppTextStyles.labelLg(color: AppColors.onError),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    context.read<ProjectController>().archiveProject(project.id);
    setState(() => _selectedStatus = ProjectLifecycleStatus.archived);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${project.code} archived')),
      );
  }

  Future<void> _confirmDelete(ProjectModel project) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text('Delete Project?', style: AppTextStyles.headlineSm()),
        content: Text(
          'Permanently delete ${project.name} (${project.code}) and all associated task boards? This cannot be undone.',
          style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLg(color: AppColors.onSurfaceVariant),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.errorSoft,
              foregroundColor: AppColors.onError,
            ),
            child: Text(
              'Delete Forever',
              style: AppTextStyles.labelLg(color: AppColors.onError),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    context.read<ProjectController>().deleteProject(project.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${project.name} deleted')),
      );
    Navigator.of(context).popUntil(
      (route) => route.settings.name == AppRoutes.mainShell || route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProjectController>();
    final project = controller.getById(_targetProjectId) ??
        controller.selectedProject;

    if (project == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Edit Project', showBackButton: true),
              Expanded(
                child: Center(child: Text('Project record unavailable')),
              ),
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
              title: 'Edit Project',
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
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryContainer,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'EDITING PROJECT • ${project.code}',
                            style: AppTextStyles.dataMono(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Edit Project Details',
                        style: AppTextStyles.headlineMd(),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Update project timeline, lifecycle status, and core metadata.',
                        style: AppTextStyles.bodyMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ProjectBannerPreviewCard(
                        hasCustomBanner: _hasCustomBanner,
                        onChangeCover: () {
                          setState(() => _hasCustomBanner = true);
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text('Cover banner updated'),
                              ),
                            );
                        },
                        onRemoveCover: () {
                          setState(() => _hasCustomBanner = false);
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppTextField(
                        label: 'Project Name *',
                        trailingLabel: Text(
                          'ID: ${project.code}',
                          style: AppTextStyles.dataMono(
                            fontSize: 10,
                            color: AppColors.outline,
                          ),
                        ),
                        hintText: 'Project Name',
                        controller: _nameController,
                        fillColor: AppColors.surfaceContainerHigh,
                        suffixIcon: const Icon(
                          Icons.verified,
                          size: 18,
                          color: AppColors.tertiary,
                        ),
                        validator: (value) => Validators.requiredField(
                          value,
                          fieldName: 'Project name',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ProjectDescriptionField(
                        controller: _descController,
                        maxLines: 4,
                        fillColor: AppColors.surfaceContainerHigh,
                        helperNote:
                            'Visible across engineering channels and deployment manifests.',
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        children: [
                          Expanded(
                            child: ProjectDatePickerField(
                              label: 'Start Date',
                              controller: _startDateController,
                              icon: Icons.calendar_today,
                              iconLeading: false,
                              fillColor: AppColors.surfaceContainerHigh,
                              onPickDate: () => _pickDate(
                                _startDateController,
                                DateTime(2024, 10, 1),
                              ),
                              validator: (value) => Validators.requiredField(
                                value,
                                fieldName: 'Start date',
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: ProjectDatePickerField(
                              label: 'Target End',
                              controller: _endDateController,
                              icon: Icons.event,
                              iconLeading: false,
                              fillColor: AppColors.surfaceContainerHigh,
                              onPickDate: () => _pickDate(
                                _endDateController,
                                DateTime(2024, 11, 30),
                              ),
                              validator: (value) => Validators.requiredField(
                                value,
                                fieldName: 'Target end date',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ProjectLifecycleSelector(
                        selectedStatus: _selectedStatus,
                        onStatusChanged: (nextStatus) {
                          setState(() => _selectedStatus = nextStatus);
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ProjectDangerZoneCard(
                        isArchived:
                            _selectedStatus == ProjectLifecycleStatus.archived,
                        onArchiveTap: () => _confirmArchive(project),
                        onDeleteTap: () => _confirmDelete(project),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        title: 'Save Changes',
                        leadingIcon: Icons.save_outlined,
                        backgroundColor: AppColors.primaryContainer,
                        foregroundColor: AppColors.onPrimaryContainer,
                        height: AppSpacing.inputHeight,
                        isLoading: _isSaving,
                        onPressed: _saveChanges,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        title: 'Cancel',
                        backgroundColor: AppColors.surfaceContainerHigh,
                        foregroundColor: AppColors.onSurfaceVariant,
                        height: 44,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
