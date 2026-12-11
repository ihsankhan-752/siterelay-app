import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/task_model.dart';

/// User telemetry greeting banner at top of `siterelay_my_tasks`.
class MyTasksProfileBanner extends StatelessWidget {
  final String userName;
  final VoidCallback onNewTask;

  const MyTasksProfileBanner({
    super.key,
    required this.userName,
    required this.onNewTask,
  });

  @override
  Widget build(BuildContext context) {
    final words = userName.trim().split(RegExp(r'\s+'));
    final initials = words.length >= 2
        ? '${words[0][0]}${words[1][0]}'.toUpperCase()
        : (words.isNotEmpty && words.first.isNotEmpty
            ? words.first[0].toUpperCase()
            : 'AM');

    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.secondaryContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Text(
            initials,
            style: AppTextStyles.headlineSm(
              color: AppColors.onSecondaryContainer,
            ),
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
                      userName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.headlineSm().copyWith(fontSize: 16),
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Icon(
                    Icons.verified,
                    size: 17,
                    color: AppColors.primary,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Senior Infrastructure Eng · Sprint 24',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelSm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        SizedBox(
          height: 44,
          child: ElevatedButton.icon(
            onPressed: onNewTask,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.surfaceContainer,
              foregroundColor: AppColors.primary,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
            ),
            icon: const Icon(Icons.add_task, size: 19),
            label: Text(
              'New',
              style: AppTextStyles.labelMd(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}

/// 2x2 Bento summary cards on `siterelay_my_tasks`.
class MyTasksSummaryGrid extends StatelessWidget {
  final int assignedCount;
  final int inProgressCount;
  final int dueSoonCount;
  final int completedCount;

  const MyTasksSummaryGrid({
    super.key,
    required this.assignedCount,
    required this.inProgressCount,
    required this.dueSoonCount,
    required this.completedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _MyTasksSummaryTile(
                title: 'Assigned',
                count: assignedCount,
                subtitle: 'Active assignments',
                icon: Icons.person_outline,
                iconBg: AppColors.primaryContainer.withValues(alpha: 0.2),
                accentColor: AppColors.primary,
                dotColor: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _MyTasksSummaryTile(
                title: 'In Progress',
                count: inProgressCount,
                subtitle: 'Active execution',
                icon: Icons.cached,
                iconBg: AppColors.secondaryContainer.withValues(alpha: 0.3),
                accentColor: AppColors.secondary,
                countColor: AppColors.onSurface,
                dotColor: AppColors.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: _MyTasksSummaryTile(
                title: 'Due Soon',
                count: dueSoonCount,
                subtitle: 'Urgent turnaround',
                icon: Icons.hourglass_top,
                iconBg: AppColors.surfaceContainerHighest,
                accentColor: AppColors.warning,
                countColor: AppColors.onSurface,
                dotColor: AppColors.warning,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _MyTasksSummaryTile(
                title: 'Completed',
                count: completedCount,
                subtitle: 'Closed this sprint',
                icon: Icons.check_circle_outline,
                iconBg: AppColors.tertiaryContainer.withValues(alpha: 0.3),
                accentColor: AppColors.tertiary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MyTasksSummaryTile extends StatelessWidget {
  final String title;
  final int count;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color accentColor;
  final Color? countColor;
  final Color? dotColor;

  const _MyTasksSummaryTile({
    required this.title,
    required this.count,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.accentColor,
    this.countColor,
    this.dotColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Icon(icon, size: 18, color: accentColor),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            '$count',
            style: AppTextStyles.headlineLg(color: countColor ?? accentColor),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              if (dotColor != null) ...[
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Expanded(
                child: Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelSm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Interactive focus area tabs inside My Tasks.
class MyTasksFocusAreaRow extends StatelessWidget {
  final String activeArea;
  final int totalCount;
  final ValueChanged<String> onSelected;

  const MyTasksFocusAreaRow({
    super.key,
    required this.activeArea,
    required this.totalCount,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    const areas = [
      'All Focus Areas',
      'Telemetry Engine',
      'Cloud Migration',
      'Mobile v2.0',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: areas.map((area) {
          final isSelected = activeArea == area;
          final showBadge = area == 'All Focus Areas';
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: Material(
              color: isSelected
                  ? AppColors.primaryContainer
                  : AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                onTap: () => onSelected(area),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: 7,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        area,
                        style: AppTextStyles.labelMd(
                          color: isSelected
                              ? AppColors.onPrimaryContainer
                              : AppColors.onSurfaceVariant,
                        ),
                      ),
                      if (showBadge) ...[
                        const SizedBox(width: 6),
                        Container(
                          width: 18,
                          height: 18,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.onPrimaryContainer
                                    .withValues(alpha: 0.2)
                                : AppColors.surfaceContainerHigh,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$totalCount',
                            style: AppTextStyles.labelSm(
                              color: isSelected
                                  ? AppColors.onPrimaryContainer
                                  : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Section header for Today / Upcoming / Overdue groups in My Tasks.
class MyTaskGroupHeader extends StatelessWidget {
  final String title;
  final String badgeLabel;
  final Color badgeBg;
  final Color badgeFg;
  final IconData? badgeIcon;
  final Color? dotColor;
  final String trailingHint;

  const MyTaskGroupHeader({
    super.key,
    required this.title,
    required this.badgeLabel,
    required this.badgeBg,
    required this.badgeFg,
    this.badgeIcon,
    this.dotColor,
    required this.trailingHint,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(title, style: AppTextStyles.headlineSm()),
            const SizedBox(width: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (dotColor != null) ...[
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                  ] else if (badgeIcon != null) ...[
                    Icon(badgeIcon, size: 12, color: badgeFg),
                    const SizedBox(width: 4),
                  ],
                  Text(badgeLabel, style: AppTextStyles.labelSm(color: badgeFg)),
                ],
              ),
            ),
          ],
        ),
        Text(
          trailingHint,
          style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// Personal task row card with completion checkbox inside `siterelay_my_tasks`.
class MyTaskItemCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onToggleComplete;
  final VoidCallback onTap;

  const MyTaskItemCard({
    super.key,
    required this.task,
    required this.onToggleComplete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasUrgentTopBar =
        task.bucket == TaskScheduleBucket.today && !task.isCompleted;
    final hasOverdueLeftBar = task.isOverdue && !task.isCompleted;

    final (priorityBg, priorityFg, priorityIcon) = switch (task.priority) {
      TaskPriority.urgent => (
          AppColors.errorContainer.withValues(alpha: 0.4),
          AppColors.errorSoft,
          Icons.priority_high,
        ),
      TaskPriority.high => (
          AppColors.surfaceContainerHighest,
          AppColors.warning,
          Icons.flag_outlined,
        ),
      TaskPriority.medium => (
          AppColors.surfaceContainerHighest,
          AppColors.onSurfaceVariant,
          Icons.flag_outlined,
        ),
      TaskPriority.low => (
          AppColors.surfaceContainerHighest,
          AppColors.outline,
          Icons.flag_outlined,
        ),
    };

    return Opacity(
      opacity: task.isCompleted ? 0.7 : 1.0,
      child: Material(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasOverdueLeftBar)
                  Container(width: 4, color: AppColors.warning),
                Expanded(
                  child: Column(
                    children: [
                      if (hasUrgentTopBar)
                        Container(
                          height: 3,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.error,
                                AppColors.error.withValues(alpha: 0.4),
                                AppColors.transparent,
                              ],
                            ),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 44,
                                  height: 44,
                                  child: IconButton(
                                    onPressed: onToggleComplete,
                                    padding: EdgeInsets.zero,
                                    icon: Icon(
                                      task.isCompleted
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                      size: 24,
                                      color: task.isCompleted
                                          ? AppColors.tertiary
                                          : AppColors.outline,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            task.code,
                                            style: AppTextStyles.dataMono(
                                              fontSize: 11,
                                              color: AppColors.onSurfaceVariant,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Container(
                                            width: 4,
                                            height: 4,
                                            decoration: const BoxDecoration(
                                              color: AppColors
                                                  .surfaceContainerHighest,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              task.focusAreaTag,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppTextStyles.labelSm(
                                                color: AppColors.secondary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        task.title,
                                        style: AppTextStyles.labelLg().copyWith(
                                          decoration: task.isCompleted
                                              ? TextDecoration.lineThrough
                                              : null,
                                          decorationColor: AppColors.outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: priorityBg,
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusDefault,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        priorityIcon,
                                        size: 13,
                                        color: priorityFg,
                                      ),
                                      const SizedBox(width: 3),
                                      Text(
                                        task.priorityLabel,
                                        style: AppTextStyles.labelSm(
                                          color: priorityFg,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerLow
                                    .withValues(alpha: 0.7),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusLg,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          hasOverdueLeftBar
                                              ? Icons.warning_amber_rounded
                                              : Icons.schedule,
                                          size: 15,
                                          color: hasOverdueLeftBar
                                              ? AppColors.warning
                                              : hasUrgentTopBar
                                                  ? AppColors.errorSoft
                                                  : AppColors.onSurfaceVariant,
                                        ),
                                        const SizedBox(width: 5),
                                        Flexible(
                                          child: Text(
                                            task.dueLabel,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: AppTextStyles.labelSm(
                                              color: hasOverdueLeftBar
                                                  ? AppColors.warning
                                                  : hasUrgentTopBar
                                                      ? AppColors.errorSoft
                                                      : AppColors
                                                          .onSurfaceVariant,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: task.isCompleted
                                          ? AppColors.tertiaryContainer
                                              .withValues(alpha: 0.3)
                                          : task.status == TaskStatus.review
                                              ? AppColors.primaryContainer
                                                  .withValues(alpha: 0.25)
                                              : task.status ==
                                                      TaskStatus.inProgress
                                                  ? AppColors.secondaryContainer
                                                      .withValues(alpha: 0.4)
                                                  : AppColors
                                                      .surfaceContainerHighest,
                                      borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusFull,
                                      ),
                                    ),
                                    child: Text(
                                      task.statusLabel,
                                      style: AppTextStyles.labelSm(
                                        color: task.isCompleted
                                            ? AppColors.tertiary
                                            : task.status == TaskStatus.review
                                                ? AppColors.primary
                                                : task.status ==
                                                        TaskStatus.inProgress
                                                    ? AppColors.secondary
                                                    : AppColors
                                                        .onSurfaceVariant,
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
            ),
          ),
        ),
      ),
    );
  }
}
