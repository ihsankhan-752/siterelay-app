import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/task_model.dart';
import '../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/buttons/secondary_button.dart';

void showUpdateTaskStatusModal(
  BuildContext context,
  TaskModel task, {
  required ValueChanged<TaskStatus> onStatusChanged,
}) {
  final messenger = ScaffoldMessenger.of(context);
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.lg,
          AppSpacing.screenMargin,
          AppSpacing.lg + MediaQuery.of(sheetContext).viewInsets.bottom,
        ),
        child: UpdateTaskStatusSheet(
          task: task,
          onStatusChanged: onStatusChanged,
          onSaved: () {
            Navigator.of(sheetContext).pop();
            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text('${task.code} status updated')),
              );
          },
        ),
      ),
    ),
  );
}

class UpdateTaskStatusSheet extends StatefulWidget {
  final TaskModel task;
  final VoidCallback onSaved;
  final ValueChanged<TaskStatus>? onStatusChanged;

  const UpdateTaskStatusSheet({
    super.key,
    required this.task,
    required this.onSaved,
    this.onStatusChanged,
  });

  @override
  State<UpdateTaskStatusSheet> createState() => _UpdateTaskStatusSheetState();
}

class _UpdateTaskStatusSheetState extends State<UpdateTaskStatusSheet> {
  late TaskStatus _selectedStatus;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.task.status;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _selectStatus(TaskStatus status) {
    setState(() => _selectedStatus = status);
  }

  void _insertSnippet(String text) {
    final current = _noteController.text;
    final next = current.isEmpty ? '$text: ' : '$current • $text';
    setState(() {
      _noteController.text = next;
      _noteController.selection = TextSelection.collapsed(offset: next.length);
    });
  }

  void _handleSave() {
    widget.onStatusChanged?.call(_selectedStatus);
    widget.onSaved();
  }

  void _handleCancel() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final options = [
      (
        TaskStatus.todo,
        'To Do',
        'Task is queued in the project backlog ready for pickup.',
        Icons.radio_button_unchecked,
        AppColors.outline,
      ),
      (
        TaskStatus.inProgress,
        'In Progress',
        'Actively being developed, coded, or triaged.',
        Icons.sync,
        AppColors.primary,
      ),
      (
        TaskStatus.review,
        'Review',
        'Code PR submitted or awaiting project manager QA validation.',
        Icons.rate_review_outlined,
        AppColors.secondary,
      ),
      (
        TaskStatus.completed,
        'Completed',
        'Milestone requirements met, tested, and merged into main branch.',
        Icons.check_circle_outline,
        AppColors.tertiary,
      ),
    ];

    final (
      feedbackIcon,
      feedbackColor,
      feedbackText,
    ) = switch (_selectedStatus) {
      TaskStatus.completed => (
        Icons.check_circle_outline,
        AppColors.tertiary,
        'Ready to auto-close linked issues and trigger deploy pipeline.',
      ),
      TaskStatus.review => (
        Icons.visibility_outlined,
        AppColors.secondary,
        'Reviewers will receive an automated low-latency webhook alert.',
      ),
      TaskStatus.todo => (
        Icons.history,
        AppColors.outline,
        'Task will return to backlogged queue status.',
      ),
      TaskStatus.inProgress => (
        Icons.bolt,
        AppColors.tertiary,
        'Telemetry event will notify @sec-ops channel on save.',
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Center(
          child: TelemetryStatusPill(
            label: 'TELEMETRY ACTIVE • SITERELAY MESH',
            dotColor: AppColors.tertiary,
            textColor: AppColors.onSurfaceVariant,
            backgroundColor: AppColors.surfaceContainerHigh,
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusDefault,
                          ),
                        ),
                        child: Text(
                          widget.task.code,
                          style: AppTextStyles.dataMono(
                            fontSize: 12,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Row(
                        children: [
                          const Icon(
                            Icons.fork_right,
                            size: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            widget.task.branchName,
                            style: AppTextStyles.bodySm(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer.withValues(
                        alpha: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.sync,
                          size: 14,
                          color: AppColors.secondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          widget.task.statusLabel,
                          style: AppTextStyles.labelSm(
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(widget.task.title, style: AppTextStyles.headlineSm()),
              const SizedBox(height: 2),
              Text(
                'Target release: Sprint 42 • ${widget.task.projectName}',
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'SELECT TARGET EXECUTION STATE',
              style: AppTextStyles.labelSm(
                color: AppColors.onSurfaceVariant,
              ).copyWith(letterSpacing: 0.8),
            ),
            Row(
              children: [
                const Icon(Icons.tune, size: 14, color: AppColors.outline),
                const SizedBox(width: 4),
                Text(
                  'Instant Sync',
                  style: AppTextStyles.bodySm(color: AppColors.outline),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ...options.map((entry) {
          final isSelected = _selectedStatus == entry.$1;
          final isCurrent = widget.task.status == entry.$1;

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
            child: Material(
              color: isSelected
                  ? AppColors.surfaceContainerHigh
                  : AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                onTap: () => _selectStatus(entry.$1),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryContainer
                              : AppColors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusLg,
                          ),
                        ),
                        child: Icon(
                          entry.$4,
                          size: 20,
                          color: isSelected
                              ? AppColors.onPrimaryContainer
                              : entry.$5,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: AppSpacing.sm,
                              children: [
                                Text(entry.$2, style: AppTextStyles.labelLg()),
                                if (isCurrent)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(
                                        alpha: 0.18,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusFull,
                                      ),
                                    ),
                                    child: Text(
                                      'Current State',
                                      style: AppTextStyles.labelSm(
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              entry.$3,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodySm(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Container(
                        width: 20,
                        height: 20,
                        margin: const EdgeInsets.only(top: 2),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.surfaceContainerHighest,
                          shape: BoxShape.circle,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                size: 14,
                                color: AppColors.onPrimary,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Status Transition Note',
              style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
            ),
            Text(
              'Optional',
              style: AppTextStyles.labelSm(color: AppColors.outline),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Column(
            children: [
              TextField(
                controller: _noteController,
                maxLines: 3,
                style: AppTextStyles.bodyMd(),
                decoration: InputDecoration(
                  hintText:
                      'Add a status transition note or PR link (e.g. github.com/siterelay/pull/892)...',
                  hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    QuickNoteTag(
                      label: '+ QA Verified',
                      onTap: () => _insertSnippet('QA Passed'),
                    ),
                    const SizedBox(width: 6),
                    QuickNoteTag(
                      label: '+ Cluster Block',
                      onTap: () => _insertSnippet('Blocked by cluster'),
                    ),
                    const SizedBox(width: 6),
                    QuickNoteTag(
                      label: '+ Ready Staging',
                      onTap: () => _insertSnippet('Ready for Staging'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          ),
          child: Row(
            children: [
              Icon(feedbackIcon, size: 18, color: feedbackColor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  feedbackText,
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        PrimaryButton(
          title: 'Save Changes',
          leadingIcon: Icons.check,
          height: AppSpacing.inputHeight,
          onPressed: _handleSave,
        ),
        const SizedBox(height: AppSpacing.xs + 2),
        SecondaryButton(
          title: 'Cancel',
          backgroundColor: AppColors.surfaceContainerLow,
          foregroundColor: AppColors.onSurfaceVariant,
          height: 44,
          onPressed: _handleCancel,
        ),
      ],
    );
  }
}

class QuickNoteTag extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const QuickNoteTag({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          child: Text(
            label,
            style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
          ),
        ),
      ),
    );
  }
}
