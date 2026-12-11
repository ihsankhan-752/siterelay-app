import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/task_model.dart';

class TaskSpecCard extends StatelessWidget {
  final TaskModel task;

  const TaskSpecCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TASK ITEM',
            style: AppTextStyles.labelSm(
              color: AppColors.outline,
            ).copyWith(letterSpacing: 0.8),
          ),
          const SizedBox(height: 4),
          Text(task.title, style: AppTextStyles.headlineMd()),
          const SizedBox(height: AppSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Text(
              task.description,
              style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
            ),
          ),
          if (task.diagnosticTags.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              children: task.diagnosticTags.take(2).indexed.map((entry) {
                final isFirst = entry.$1 == 0;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: isFirst ? AppSpacing.sm : 0,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusLg,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isFirst ? Icons.verified_user_outlined : Icons.sync,
                            size: 16,
                            color: isFirst
                                ? AppColors.tertiary
                                : AppColors.primary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              entry.$2,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.dataMono(
                                fontSize: 11,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

/// Overview telemetry metadata card on `siterelay_task_details`.
class TaskOverviewMetaCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onProjectTap;

  const TaskOverviewMetaCard({
    super.key,
    required this.task,
    required this.onProjectTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'OVERVIEW TELEMETRY',
                style: AppTextStyles.labelSm(
                  color: AppColors.outline,
                ).copyWith(letterSpacing: 0.8),
              ),
              Row(
                children: [
                  const Icon(Icons.tune, size: 14, color: AppColors.tertiary),
                  const SizedBox(width: 4),
                  Text(
                    'Synchronized',
                    style: AppTextStyles.labelSm(color: AppColors.tertiary),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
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
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Project',
                          style: AppTextStyles.labelSm(
                            color: AppColors.outline,
                          ),
                        ),
                        const SizedBox(height: 3),
                        InkWell(
                          onTap: onProjectTap,
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  task.projectName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.labelMd(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.north_east,
                                size: 14,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Company',
                          style: AppTextStyles.labelSm(
                            color: AppColors.outline,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          task.companyName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.labelMd(
                            color: AppColors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusLg,
                            ),
                          ),
                          child: const Icon(
                            Icons.date_range_outlined,
                            size: 20,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Target Due Date',
                              style: AppTextStyles.labelSm(
                                color: AppColors.outline,
                              ),
                            ),
                            Text(
                              task.dueDateFormatted,
                              style: AppTextStyles.labelMd(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: Text(
                        task.dueCountdownLabel,
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  const Icon(
                    Icons.edit_note,
                    size: 16,
                    color: AppColors.outline,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      task.createdByNote,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.history, size: 16, color: AppColors.outline),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      task.updatedNote,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Task Assignment section on `siterelay_task_details`.
class TaskAssignmentCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onReassignTap;

  const TaskAssignmentCard({
    super.key,
    required this.task,
    required this.onReassignTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TASK ASSIGNMENT',
                style: AppTextStyles.labelSm(
                  color: AppColors.outline,
                ).copyWith(letterSpacing: 0.8),
              ),
              Text(
                task.isUnassigned ? 'Unassigned' : '1 Active Assignee',
                style: AppTextStyles.labelSm(color: AppColors.primary),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusXl,
                          ),
                        ),
                        child: Text(
                          task.assigneeInitials ?? '--',
                          style: AppTextStyles.headlineSm(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      if (!task.isUnassigned)
                        const Positioned(
                          right: -2,
                          bottom: -2,
                          child: CircleAvatar(
                            radius: 7,
                            backgroundColor: AppColors.tertiary,
                          ),
                        ),
                    ],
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
                                task.assigneeName ?? 'Unassigned Task',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.headlineSm().copyWith(
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            if (!task.isUnassigned) ...[
                              const SizedBox(width: 5),
                              const Icon(
                                Icons.verified,
                                size: 16,
                                color: AppColors.tertiary,
                              ),
                            ],
                          ],
                        ),
                        Text(
                          task.assigneeEmail ?? 'Tap Reassign to assign member',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        if (task.assigneeRoleSubtitle != null) ...[
                          const SizedBox(height: 3),
                          Text(
                            task.assigneeRoleSubtitle!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelSm(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  ElevatedButton.icon(
                    onPressed: onReassignTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.onSurface,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusLg,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.sync_alt, size: 15),
                    label: Text('Reassign', style: AppTextStyles.labelSm()),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.tertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Workload: ${task.workloadLabel}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.labelSm(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              task.branchName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.dataMono(
                                fontSize: 11,
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Activity & Audit trail timeline card on `siterelay_task_details`.
class TaskActivityTrailCard extends StatelessWidget {
  final List<TaskAuditEntry> entries;
  final VoidCallback onFullLogTap;

  const TaskActivityTrailCard({
    super.key,
    required this.entries,
    required this.onFullLogTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ACTIVITY & AUDIT TRAIL',
                style: AppTextStyles.labelSm(
                  color: AppColors.outline,
                ).copyWith(letterSpacing: 0.8),
              ),
              InkWell(
                onTap: onFullLogTap,
                child: Row(
                  children: [
                    Text(
                      'Full Log',
                      style: AppTextStyles.labelSm(color: AppColors.primary),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      size: 15,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: entries.isEmpty
              ? Text(
                  'No state transitions logged yet.',
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                )
              : Column(
                  children: List.generate(entries.length, (index) {
                    final entry = entries[index];
                    final isLast = index == entries.length - 1;
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: isLast ? 0 : AppSpacing.md,
                      ),
                      child: _AuditEntryRow(entry: entry),
                    );
                  }),
                ),
        ),
      ],
    );
  }
}

class _AuditEntryRow extends StatelessWidget {
  final TaskAuditEntry entry;

  const _AuditEntryRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    final (icon, iconBg, iconFg) = switch (entry.kind) {
      'commit' => (
        Icons.commit,
        AppColors.primaryContainer.withValues(alpha: 0.2),
        AppColors.primary,
      ),
      'status' => (
        Icons.motion_photos_on_outlined,
        AppColors.secondaryContainer.withValues(alpha: 0.35),
        AppColors.onSecondaryContainer,
      ),
      _ => (
        Icons.person_add_outlined,
        AppColors.surfaceContainerHigh,
        AppColors.onSurfaceVariant,
      ),
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
          child: Icon(icon, size: 17, color: iconFg),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      entry.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelMd(color: AppColors.onSurface),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    entry.timeAgo,
                    style: AppTextStyles.labelSm(color: AppColors.outline),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                entry.description,
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Interactive status selector bottom sheet on `siterelay_task_details`.
class TaskStatusBottomSheet extends StatelessWidget {
  final TaskModel task;
  final ValueChanged<TaskStatus> onSelectStatus;

  const TaskStatusBottomSheet({
    super.key,
    required this.task,
    required this.onSelectStatus,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (TaskStatus.todo, 'To Do', AppColors.outline, null),
      (TaskStatus.inProgress, 'In Progress', AppColors.primary, null),
      (TaskStatus.review, 'In Code Review', AppColors.warning, 'PR #104'),
      (TaskStatus.completed, 'Completed / Merged', AppColors.tertiary, null),
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Update State', style: AppTextStyles.headlineSm()),
                    Text(
                      '${task.code} • ${task.projectName}',
                      style: AppTextStyles.labelSm(color: AppColors.outline),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.close,
                    size: 20,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            ...items.map((item) {
              final isSelected = task.status == item.$1;
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Material(
                  color: isSelected
                      ? AppColors.secondaryContainer
                      : AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    onTap: () {
                      onSelectStatus(item.$1);
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: item.$3,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Text(
                                item.$2,
                                style: AppTextStyles.labelMd(
                                  color: isSelected
                                      ? AppColors.onSecondaryContainer
                                      : AppColors.onSurface,
                                ),
                              ),
                            ],
                          ),
                          if (item.$4 != null && !isSelected)
                            Text(
                              item.$4!,
                              style: AppTextStyles.dataMono(
                                fontSize: 11,
                                color: AppColors.outline,
                              ),
                            )
                          else if (isSelected)
                            const Icon(
                              Icons.check,
                              size: 18,
                              color: AppColors.primary,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
