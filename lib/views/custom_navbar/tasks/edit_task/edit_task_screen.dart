import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/task_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../utils/validators.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/buttons/secondary_button.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../../../../widgets/text_fields/app_text_field.dart';
import '../../projects/widgets/project_form_fields.dart';
import '../widgets/task_form_widgets.dart';
import 'widgets/edit_task_due_date_card.dart';
import 'widgets/edit_task_reference_pill.dart';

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

  TaskModel? _resolveInitialTask() {
    if (AppLists.tasks.isEmpty) return null;
    if (widget.taskId == null) return AppLists.tasks.first;
    for (final task in AppLists.tasks) {
      if (task.id == widget.taskId) return task;
    }
    return AppLists.tasks.first;
  }

  @override
  void initState() {
    super.initState();
    final resolved = _resolveInitialTask();
    if (resolved != null) {
      _task = resolved;
      _titleController.text = resolved.title;
      _descriptionController.text = resolved.description;
      _priority = resolved.priority;
      _hasDueDate = resolved.dueLabel != 'No due date';
    } else {
      _priority = TaskPriority.medium;
    }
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

  void _clearDueDate() {
    setState(() => _hasDueDate = false);
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  void _dismissDialog(BuildContext dialogContext, bool confirmed) {
    Navigator.of(dialogContext).pop(confirmed);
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

    final formattedDate = _hasDueDate
        ? formatProjectDate(_dueDate)
        : 'Unscheduled';
    final dueLabel = _hasDueDate ? formattedDate : 'No due date';

    setState(() {
      _task = task.copyWith(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        priority: _priority,
        dueLabel: dueLabel,
        dueDateFormatted: formattedDate,
      );
      _isSaving = false;
    });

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
            onPressed: () => _dismissDialog(dialogContext, false),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLg(color: AppColors.onSurfaceVariant),
            ),
          ),
          TextButton(
            onPressed: () => _dismissDialog(dialogContext, true),
            child: Text(
              'Delete Permanently',
              style: AppTextStyles.labelLg(color: AppColors.errorSoft),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${task.code} deleted permanently')),
      );
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.mainShell, (route) => false);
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
            const AppTopBar(title: 'Edit Task', showBackButton: true),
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
                      EditTaskReferencePill(
                        code: task.code,
                        projectName: task.projectName,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppTextField(
                        label: 'Task Title *',
                        hintText: 'Enter concise task title',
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
                        label: 'Task Description',
                        hintText:
                            'Update scope details, rollout notes, or edge-case criteria...',
                        toolbarOnTop: true,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TaskPriorityGridSelector(
                        selectedPriority: _priority,
                        onChanged: _onPriorityChanged,
                        headerLabel: 'Priority Level *',
                        trailingTag: 'Telemetry Weighted',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      EditTaskDueDateCard(
                        dateText: _hasDueDate
                            ? formatProjectDate(_dueDate)
                            : 'No due date set',
                        hasDueDate: _hasDueDate,
                        onClear: _clearDueDate,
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
                        onPressed: _cancel,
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
