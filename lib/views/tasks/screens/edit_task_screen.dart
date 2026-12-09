import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/task_model.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../../projects/widgets/project_form_fields.dart';
import '../widgets/task_form_widgets.dart';

/// Edit Task screen matching `siterelay_edit_task`.
class EditTaskScreen extends StatefulWidget {
  final String? taskId;

  const EditTaskScreen({super.key, this.taskId});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  TaskModel? _task;
  late TaskPriority _priority;
  DateTime _dueDate = DateTime.now().add(const Duration(days: 3));
  bool _hasDueDate = true;
  bool _isSaving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_task != null) return;

    final controller = context.read<TaskController>();
    final resolved =
        (widget.taskId != null ? controller.getById(widget.taskId!) : null) ??
            controller.selectedTask;
    if (resolved != null) {
      _task = resolved;
      _titleController.text = resolved.title;
      _descriptionController.text = resolved.description;
      _priority = resolved.priority;
      _hasDueDate = resolved.dueLabel != 'No due date';
    } else {
      _priority = TaskPriority.medium;
    }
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
      initialDate: _dueDate,
      firstDate: DateTime(2024, 1, 1),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked == null) return;
    setState(() {
      _dueDate = picked;
      _hasDueDate = true;
    });
  }

  Future<void> _saveChanges(TaskModel task) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;

    final formattedDate =
        _hasDueDate ? formatProjectDate(_dueDate) : 'Unscheduled';
    final dueLabel = _hasDueDate ? formattedDate : 'No due date';

    context.read<TaskController>().updateTask(
          taskId: task.id,
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          priority: _priority,
          dueLabel: dueLabel,
          dueDateFormatted: formattedDate,
        );

    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${task.code} updated successfully')),
      );
    Navigator.of(context).pop();
  }

  Future<void> _confirmDelete(TaskModel task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text('Delete ${task.code}?', style: AppTextStyles.headlineSm()),
        content: Text(
          'This removes "${task.title}" and its telemetry audit history permanently.',
          style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLg(color: AppColors.onSurfaceVariant),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              'Delete Permanently',
              style: AppTextStyles.labelLg(color: AppColors.errorSoft),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    context.read<TaskController>().deleteTask(task.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${task.code} deleted permanently')),
      );
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.mainShell,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final task = _task;
    if (task == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Edit Task', showBackButton: true),
              Expanded(child: Center(child: Text('Task record unavailable'))),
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
              title: 'Edit Task',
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
                      _EditTaskReferencePill(
                        code: task.code,
                        projectName: task.projectName,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppTextField(
                        label: 'Task Title *',
                        hintText: 'Enter concise task title',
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
                        label: 'Task Description',
                        hintText:
                            'Update scope details, rollout notes, or edge-case criteria...',
                        toolbarOnTop: true,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TaskPriorityGridSelector(
                        selectedPriority: _priority,
                        onChanged: (next) => setState(() => _priority = next),
                        headerLabel: 'Priority Level *',
                        trailingTag: 'Telemetry Weighted',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _EditTaskDueDateCard(
                        dateText: _hasDueDate
                            ? formatProjectDate(_dueDate)
                            : 'No due date set',
                        hasDueDate: _hasDueDate,
                        onClear: () => setState(() => _hasDueDate = false),
                        onPickDate: _pickDueDate,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TaskGovernancePolicyCard(
                        icon: Icons.verified_user_outlined,
                        title: 'Task Governance Policy',
                        tag: 'L2 RULE',
                        description:
                            'Structural changes automatically notify ${task.assigneeName ?? 'unassigned triage pool'} and update audit logs.',
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        title: 'Save Changes',
                        leadingIcon: Icons.save_outlined,
                        backgroundColor: AppColors.primaryContainer,
                        foregroundColor: AppColors.onPrimaryContainer,
                        isLoading: _isSaving,
                        onPressed: () => _saveChanges(task),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        title: 'Cancel',
                        backgroundColor: AppColors.surfaceContainerHigh,
                        foregroundColor: AppColors.onSurfaceVariant,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Center(
                        child: TextButton.icon(
                          onPressed: () => _confirmDelete(task),
                          icon: const Icon(
                            Icons.delete_forever_outlined,
                            color: AppColors.errorSoft,
                            size: 19,
                          ),
                          label: Text(
                            'Delete Task Permanently',
                            style: AppTextStyles.labelLg(
                              color: AppColors.errorSoft,
                            ),
                          ),
                        ),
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

class _EditTaskReferencePill extends StatelessWidget {
  final String code;
  final String projectName;

  const _EditTaskReferencePill({
    required this.code,
    required this.projectName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.edit_note,
            size: 16,
            color: AppColors.primary,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              '$code • $projectName',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.dataMono(
                fontSize: 12,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditTaskDueDateCard extends StatelessWidget {
  final String dateText;
  final bool hasDueDate;
  final VoidCallback onClear;
  final VoidCallback onPickDate;

  const _EditTaskDueDateCard({
    required this.dateText,
    required this.hasDueDate,
    required this.onClear,
    required this.onPickDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Target Due Date', style: AppTextStyles.labelLg()),
        const SizedBox(height: AppSpacing.xs),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.event_outlined,
                size: 20,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  dateText,
                  style: AppTextStyles.bodyMd(
                    color: hasDueDate
                        ? AppColors.onSurface
                        : AppColors.outline,
                  ),
                ),
              ),
              if (hasDueDate)
                TextButton(
                  onPressed: onClear,
                  style: TextButton.styleFrom(
                    minimumSize: const Size(0, 32),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  child: Text(
                    'Clear X',
                    style: AppTextStyles.labelSm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              const SizedBox(width: 4),
              FilledButton.tonal(
                onPressed: onPickDate,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.surfaceContainerHigh,
                  foregroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  minimumSize: const Size(0, 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                ),
                child: Text(
                  'Change',
                  style: AppTextStyles.labelSm(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
