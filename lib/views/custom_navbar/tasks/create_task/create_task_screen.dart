import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';
import '../../../../models/task_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../utils/validators.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/buttons/secondary_button.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../../../../widgets/text_fields/app_text_field.dart';
import '../../projects/widgets/project_form_fields.dart';
import '../widgets/task_form_widgets.dart';
import 'widgets/new_work_item_intro_card.dart';
import 'widgets/project_context_card.dart';
import 'widgets/target_due_date_section.dart';

class CreateTaskScreen extends StatefulWidget {
  final String? initialProjectId;

  const CreateTaskScreen({super.key, this.initialProjectId});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedProjectId;
  TaskPriority _priority = TaskPriority.medium;
  DateTime _targetDueDate = DateTime.now().add(const Duration(days: 1));
  String _duePreset = 'Tomorrow';
  bool _hasExplicitDueDate = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _selectedProjectId =
        widget.initialProjectId ??
        (AppLists.projects.isNotEmpty ? AppLists.projects.first.id : null);
    _titleController.addListener(_handleTitleChanged);
  }

  @override
  void dispose() {
    _titleController.removeListener(_handleTitleChanged);
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleTitleChanged() {
    setState(() {});
  }

  String? _validateTitle(String? value) {
    final requiredMsg = Validators.requiredField(
      value,
      fieldName: 'Task title',
    );
    if (requiredMsg != null) return requiredMsg;
    if ((value?.trim().length ?? 0) > 120) {
      return 'Task title cannot exceed 120 characters';
    }
    return null;
  }

  void _onPriorityChanged(TaskPriority next) {
    setState(() => _priority = next);
  }

  void _selectProject(BuildContext sheetContext, String projectId) {
    setState(() => _selectedProjectId = projectId);
    Navigator.of(sheetContext).pop();
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  ProjectModel? _resolveSelectedProject() {
    if (AppLists.projects.isEmpty) return null;
    if (_selectedProjectId != null) {
      for (final project in AppLists.projects) {
        if (project.id == _selectedProjectId) return project;
      }
    }
    return AppLists.projects.first;
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _targetDueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked == null) return;
    setState(() {
      _targetDueDate = picked;
      _duePreset = 'Custom';
      _hasExplicitDueDate = true;
    });
  }

  void _selectPreset(String preset, int daysAhead) {
    setState(() {
      _duePreset = preset;
      _targetDueDate = DateTime.now().add(Duration(days: daysAhead));
      _hasExplicitDueDate = true;
    });
  }

  void _openProjectPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select Target Project', style: AppTextStyles.headlineSm()),
              const SizedBox(height: AppSpacing.md),
              ...AppLists.projects.map(
                (project) => ListTile(
                  leading: const Icon(
                    Icons.folder_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(project.name, style: AppTextStyles.labelLg()),
                  subtitle: Text(
                    project.code,
                    style: AppTextStyles.dataMono(
                      fontSize: 11,
                      color: AppColors.outline,
                    ),
                  ),
                  trailing: project.id == _selectedProjectId
                      ? const Icon(
                          Icons.check_circle,
                          color: AppColors.tertiary,
                        )
                      : null,
                  onTap: () => _selectProject(sheetContext, project.id),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submit(ProjectModel? project) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (project == null) return;

    setState(() => _isSubmitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 220));
    if (!mounted) return;

    const createdCode = 'SR-1440';
    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$createdCode created in ${project.name}')),
      );
    Navigator.of(context).pushReplacementNamed(AppRoutes.taskDetails);
  }

  @override
  Widget build(BuildContext context) {
    final selectedProject = _resolveSelectedProject();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Create Task', showBackButton: true),
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    AppSpacing.sm,
                    AppSpacing.screenMargin,
                    AppSpacing.xxl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const NewWorkItemIntroCard(),
                      const SizedBox(height: AppSpacing.lg),
                      if (selectedProject != null) ...[
                        ProjectContextCard(
                          project: selectedProject,
                          onTap: _openProjectPicker,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                      AppTextField(
                        label: 'Task Title *',
                        hintText: 'e.g., Implement OAuth2 JWT token refresh',
                        controller: _titleController,
                        validator: _validateTitle,
                        trailingLabel: Text(
                          '${_titleController.text.length} / 120',
                          style: AppTextStyles.dataMono(
                            fontSize: 11,
                            color: AppColors.outline,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TaskMarkdownEditor(
                        controller: _descriptionController,
                        label: 'Description',
                        hintText:
                            'Provide task context, acceptance criteria, or API schemas...',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TaskPriorityGridSelector(
                        selectedPriority: _priority,
                        onChanged: _onPriorityChanged,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TargetDueDateSection(
                        dateLabel: _hasExplicitDueDate
                            ? formatProjectDate(_targetDueDate)
                            : 'Select date',
                        hasSelection: _hasExplicitDueDate,
                        selectedPreset: _duePreset,
                        onPickDate: _pickDueDate,
                        onSelectPreset: _selectPreset,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const TaskGovernancePolicyCard(
                        icon: Icons.info_outline,
                        title: 'Initial Task Assignment Notice',
                        description:
                            'Newly created tasks start as Unassigned. Project managers and workspace admins can triage and dispatch assignments immediately after creation.',
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        title: 'Create Task',
                        leadingIcon: Icons.add_task,
                        backgroundColor: AppColors.primaryContainer,
                        foregroundColor: AppColors.onPrimaryContainer,
                        isLoading: _isSubmitting,
                        onPressed: () => _submit(selectedProject),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        title: 'Cancel',
                        backgroundColor: AppColors.surfaceContainerHigh,
                        foregroundColor: AppColors.onSurfaceVariant,
                        onPressed: _cancel,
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
