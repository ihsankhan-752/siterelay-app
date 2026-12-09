import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/task_model.dart';

/// Shared Markdown-supported description editor used in Create & Edit Task.
class TaskMarkdownEditor extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final bool toolbarOnTop;

  const TaskMarkdownEditor({
    super.key,
    required this.controller,
    this.label = 'Description',
    this.hintText = 'Provide task context, acceptance criteria, or API schemas...',
    this.toolbarOnTop = false,
  });

  void _insertMarkdown(String token) {
    final current = controller.text;
    final next = current.isEmpty ? token : '$current$token';
    controller.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: next.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final toolbar = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: toolbarOnTop
            ? AppColors.surfaceContainerHigh
            : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(
          top: toolbarOnTop
              ? const Radius.circular(AppSpacing.radiusXl)
              : Radius.zero,
          bottom: toolbarOnTop
              ? Radius.zero
              : const Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      child: Row(
        children: [
          _ToolbarIconButton(
            icon: Icons.format_bold,
            tooltip: 'Bold',
            onTap: () => _insertMarkdown('**bold**'),
          ),
          _ToolbarIconButton(
            icon: Icons.format_italic,
            tooltip: 'Italic',
            onTap: () => _insertMarkdown('_italic_'),
          ),
          _ToolbarIconButton(
            icon: Icons.code,
            tooltip: 'Inline code',
            onTap: () => _insertMarkdown('`code`'),
          ),
          _ToolbarIconButton(
            icon: Icons.format_list_bulleted,
            tooltip: 'List',
            onTap: () => _insertMarkdown('\n- '),
          ),
          _ToolbarIconButton(
            icon: Icons.terminal,
            tooltip: 'Snippet',
            onTap: () => _insertMarkdown('\n```\n\n```'),
          ),
          const Spacer(),
          Text(
            'CRLF',
            style: AppTextStyles.dataMono(
              fontSize: 10,
              color: AppColors.outline,
            ),
          ),
        ],
      ),
    );

    final field = TextFormField(
      controller: controller,
      maxLines: 4,
      style: AppTextStyles.bodyMd(),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.bodyMd(color: AppColors.outlineVariant),
        filled: true,
        fillColor: toolbarOnTop
            ? AppColors.surfaceContainerLow
            : AppColors.surfaceContainer,
        contentPadding: const EdgeInsets.all(AppSpacing.md),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.vertical(
            top: toolbarOnTop
                ? Radius.zero
                : const Radius.circular(AppSpacing.radiusXl),
            bottom: toolbarOnTop
                ? const Radius.circular(AppSpacing.radiusXl)
                : Radius.zero,
          ),
          borderSide: BorderSide.none,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyles.labelLg()),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.code, size: 12, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Text(
                    'Markdown supported',
                    style: AppTextStyles.labelSm(color: AppColors.primary),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        if (toolbarOnTop) ...[toolbar, field] else ...[field, toolbar],
      ],
    );
  }
}

class _ToolbarIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _ToolbarIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 17, color: AppColors.onSurfaceVariant),
        ),
      ),
    );
  }
}

/// 2x2 Task Priority radio selector grid used in Create Task & Edit Task.
class TaskPriorityGridSelector extends StatelessWidget {
  final TaskPriority selectedPriority;
  final ValueChanged<TaskPriority> onChanged;
  final String headerLabel;
  final String trailingTag;

  const TaskPriorityGridSelector({
    super.key,
    required this.selectedPriority,
    required this.onChanged,
    this.headerLabel = 'Task Priority *',
    this.trailingTag = 'Triage SLA applies',
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (
        TaskPriority.low,
        'Low',
        'General maintenance',
        Icons.low_priority,
        AppColors.outline,
        AppColors.surfaceContainerHighest,
      ),
      (
        TaskPriority.medium,
        'Medium',
        'Standard sprint item',
        Icons.flag_outlined,
        AppColors.primary,
        AppColors.secondaryContainer,
      ),
      (
        TaskPriority.high,
        'High',
        'Impacting milestone',
        Icons.local_fire_department_outlined,
        AppColors.warning,
        Color(0x33F59E0B),
      ),
      (
        TaskPriority.urgent,
        'Urgent',
        'Critical blocker',
        Icons.gpp_maybe_outlined,
        AppColors.errorSoft,
        AppColors.errorContainer,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(headerLabel, style: AppTextStyles.labelLg()),
            Text(
              trailingTag,
              style: AppTextStyles.labelSm(color: AppColors.secondary),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppSpacing.sm,
          crossAxisSpacing: AppSpacing.sm,
          childAspectRatio: 1.75,
          children: items.map((entry) {
            final isSelected = selectedPriority == entry.$1;
            final accentColor = entry.$5;

            return Material(
              color: isSelected
                  ? accentColor.withValues(alpha: 0.14)
                  : AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                onTap: () => onChanged(entry.$1),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    border: Border.all(
                      color: isSelected
                          ? accentColor.withValues(alpha: 0.65)
                          : AppColors.transparent,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: entry.$6,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusDefault,
                              ),
                            ),
                            child: Icon(
                              entry.$4,
                              size: 16,
                              color: accentColor,
                            ),
                          ),
                          Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? accentColor
                                  : AppColors.surfaceContainerHighest,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(entry.$2, style: AppTextStyles.labelLg()),
                          Text(
                            entry.$3,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodySm(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

/// Shared governance notice card inside Create Task & Edit Task.
class TaskGovernancePolicyCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? tag;
  final String description;

  const TaskGovernancePolicyCard({
    super.key,
    required this.icon,
    required this.title,
    this.tag,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Icon(icon, size: 19, color: AppColors.secondary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(title, style: AppTextStyles.labelLg()),
                    ),
                    if (tag != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusDefault,
                          ),
                        ),
                        child: Text(
                          tag!,
                          style: AppTextStyles.dataMono(
                            fontSize: 10,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
