import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/project_controller.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/project_model.dart';
import '../../../models/task_model.dart';
import '../../../utils/validators.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../../projects/widgets/project_form_fields.dart';
import '../widgets/task_form_widgets.dart';

/// Create Task screen matching `siterelay_create_task`.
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
    final projectCtrl = context.read<ProjectController>();
    _selectedProjectId = widget.initialProjectId ??
        projectCtrl.selectedProject?.id ??
        (projectCtrl.projects.isNotEmpty ? projectCtrl.projects.first.id : null);
    _titleController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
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

  void _openProjectPicker(
    BuildContext context,
    ProjectController projectCtrl,
  ) {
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
              ...projectCtrl.projects.map(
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
                  onTap: () {
                    setState(() => _selectedProjectId = project.id);
                    Navigator.of(sheetContext).pop();
                  },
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

    final taskCtrl = context.read<TaskController>();
    final dueLabel = _hasExplicitDueDate
        ? formatProjectDate(_targetDueDate)
        : 'Tomorrow';
    final created = taskCtrl.createTask(
      projectId: project.id,
      projectName: project.name,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? 'Task created in ${project.name}. Configure telemetry & verification checklist prior to dispatch.'
          : _descriptionController.text.trim(),
      priority: _priority,
      dueLabel: dueLabel,
      dueDateFormatted: formatProjectDate(_targetDueDate),
    );

    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${created.code} created in ${project.name}'),
        ),
      );
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.taskDetails,
      arguments: created.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final projectCtrl = context.watch<ProjectController>();
    final selectedProject =
        (_selectedProjectId != null
            ? projectCtrl.getById(_selectedProjectId!)
            : null) ??
        projectCtrl.selectedProject;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Create Task',
              showBackButton: true,
            ),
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
                      const _NewWorkItemIntroCard(),
                      const SizedBox(height: AppSpacing.lg),
                      if (selectedProject != null) ...[
                        _ProjectContextCard(
                          project: selectedProject,
                          onTap: () =>
                              _openProjectPicker(context, projectCtrl),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                      AppTextField(
                        label: 'Task Title *',
                        hintText: 'e.g., Implement OAuth2 JWT token refresh',
                        controller: _titleController,
                        validator: (v) {
                          final requiredMsg = Validators.requiredField(
                            v,
                            fieldName: 'Task title',
                          );
                          if (requiredMsg != null) return requiredMsg;
                          if ((v?.trim().length ?? 0) > 120) {
                            return 'Task title cannot exceed 120 characters';
                          }
                          return null;
                        },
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
                        onChanged: (next) => setState(() => _priority = next),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _TargetDueDateSection(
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

class _NewWorkItemIntroCard extends StatelessWidget {
  const _NewWorkItemIntroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TelemetryStatusPill(
            label: 'New Work Item',
            dotColor: AppColors.tertiary,
            textColor: AppColors.tertiary,
            backgroundColor: Color(0x2234D399),
            useMonospace: false,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Define clear objectives and delivery parameters for your active project.',
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _ProjectContextCard extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback onTap;

  const _ProjectContextCard({required this.project, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Project *', style: AppTextStyles.labelLg()),
            Text(
              'Tap to switch workspace',
              style: AppTextStyles.labelSm(color: AppColors.outline),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Material(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: const Icon(
                      Icons.layers_outlined,
                      size: 20,
                      color: AppColors.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                project.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.labelLg(),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.tertiary.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusDefault,
                                ),
                              ),
                              child: Text(
                                'Active',
                                style: AppTextStyles.labelSm(
                                  color: AppColors.tertiary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${project.code} / ${project.sprintLabel}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.dataMono(
                            fontSize: 11,
                            color: AppColors.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.unfold_more,
                    size: 18,
                    color: AppColors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TargetDueDateSection extends StatelessWidget {
  final String dateLabel;
  final bool hasSelection;
  final String selectedPreset;
  final VoidCallback onPickDate;
  final void Function(String preset, int daysAhead) onSelectPreset;

  const _TargetDueDateSection({
    required this.dateLabel,
    required this.hasSelection,
    required this.selectedPreset,
    required this.onPickDate,
    required this.onSelectPreset,
  });

  @override
  Widget build(BuildContext context) {
    const presets = [
      ('Tomorrow', 1),
      ('End of sprint', 5),
      ('Next week', 7),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Target Due Date (Optional)', style: AppTextStyles.labelLg()),
        const SizedBox(height: AppSpacing.xs),
        Material(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onPickDate,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 14,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 19,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      dateLabel,
                      style: AppTextStyles.bodyMd(
                        color: hasSelection
                            ? AppColors.onSurface
                            : AppColors.outline,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: AppColors.outline,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: presets.map((preset) {
            final isSelected = hasSelection && selectedPreset == preset.$1;
            return ChoiceChip(
              label: Text(
                preset.$1,
                style: AppTextStyles.labelSm(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.onSurfaceVariant,
                ),
              ),
              selected: isSelected,
              showCheckmark: false,
              backgroundColor: AppColors.surfaceContainer,
              selectedColor: AppColors.primaryContainer.withValues(alpha: 0.25),
              side: BorderSide(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.outlineVariant.withValues(alpha: 0.3),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              onSelected: (_) => onSelectPreset(preset.$1, preset.$2),
            );
          }).toList(),
        ),
      ],
    );
  }
}
