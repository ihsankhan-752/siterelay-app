import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';

class ProjectBannerPreviewCard extends StatelessWidget {
  final bool hasCustomBanner;
  final VoidCallback onChangeCover;
  final VoidCallback onRemoveCover;

  const ProjectBannerPreviewCard({
    super.key,
    required this.hasCustomBanner,
    required this.onChangeCover,
    required this.onRemoveCover,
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
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: 128,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  gradient: hasCustomBanner
                      ? const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF1F234B),
                            Color(0xFF131932),
                            Color(0xFF0A0E18),
                          ],
                        )
                      : null,
                  color: hasCustomBanner
                      ? null
                      : AppColors.surfaceContainerHigh,
                ),
                child: hasCustomBanner
                    ? CustomPaint(painter: _TelemetryMeshPainter())
                    : Center(
                        child: Text(
                          'No Cover Banner Selected',
                          style: AppTextStyles.bodySm(color: AppColors.outline),
                        ),
                      ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest.withValues(
                      alpha: 0.9,
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.bolt,
                        size: 13,
                        color: AppColors.tertiary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'HEALTH: OPTIMAL',
                        style: AppTextStyles.dataMono(
                          fontSize: 10,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 16,
                bottom: -14,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withValues(alpha: 0.35),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.terminal,
                    size: 28,
                    color: AppColors.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: onChangeCover,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Container(
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.photo_camera_outlined,
                        size: 15,
                        color: AppColors.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Change Cover',
                        style: AppTextStyles.labelMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              InkWell(
                onTap: onRemoveCover,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Container(
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.delete_outline,
                        size: 15,
                        color: AppColors.errorSoft,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Remove',
                        style: AppTextStyles.labelMd(
                          color: AppColors.errorSoft,
                        ),
                      ),
                    ],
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

class _TelemetryMeshPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.14)
      ..strokeWidth = 1;

    for (double x = 24; x < size.width; x += 32) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 24; y < size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final linePaint = Paint()
      ..color = AppColors.primaryContainer.withValues(alpha: 0.6)
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.72)
      ..lineTo(size.width * 0.44, size.height * 0.36)
      ..lineTo(size.width * 0.68, size.height * 0.56)
      ..lineTo(size.width * 0.88, size.height * 0.24);
    canvas.drawPath(path, linePaint);

    final nodePaint = Paint()..color = AppColors.primary;
    canvas.drawCircle(
      Offset(size.width * 0.44, size.height * 0.36),
      3.5,
      nodePaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.68, size.height * 0.56),
      3.5,
      nodePaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.88, size.height * 0.24),
      4,
      Paint()..color = AppColors.tertiary,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 2x2 Lifecycle Phase radio grid matching `siterelay_edit_project`.
class ProjectLifecycleSelector extends StatelessWidget {
  final ProjectLifecycleStatus selectedStatus;
  final ValueChanged<ProjectLifecycleStatus> onStatusChanged;

  const ProjectLifecycleSelector({
    super.key,
    required this.selectedStatus,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (ProjectLifecycleStatus.planning, 'Planning', AppColors.outline),
      (ProjectLifecycleStatus.active, 'Active', AppColors.primary),
      (ProjectLifecycleStatus.onHold, 'On Hold', AppColors.secondaryFixed),
      (ProjectLifecycleStatus.completed, 'Completed', AppColors.tertiary),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Lifecycle Phase', style: AppTextStyles.labelLg()),
            Text(
              'SPRINT CYCLE: 04',
              style: AppTextStyles.dataMono(
                fontSize: 10,
                color: AppColors.primaryFixedDim,
              ),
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
          childAspectRatio: 2.9,
          children: items.map((entry) {
            final isSelected = selectedStatus == entry.$1;
            return Material(
              color: isSelected
                  ? AppColors.primaryContainer.withValues(alpha: 0.2)
                  : AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                onTap: () => onStatusChanged(entry.$1),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: entry.$3,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            entry.$2,
                            style: AppTextStyles.labelLg(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.onSurface,
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.check_circle,
                        size: 18,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.transparent,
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

/// Danger Zone card (Archive / Delete) matching `siterelay_edit_project`.
class ProjectDangerZoneCard extends StatelessWidget {
  final bool isArchived;
  final VoidCallback onArchiveTap;
  final VoidCallback onDeleteTap;

  const ProjectDangerZoneCard({
    super.key,
    required this.isArchived,
    required this.onArchiveTap,
    required this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 4, color: AppColors.error),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.errorContainer.withValues(
                              alpha: 0.4,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusLg,
                            ),
                          ),
                          child: const Icon(
                            Icons.warning_amber_rounded,
                            size: 18,
                            color: AppColors.errorSoft,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Archive or Delete Project',
                                style: AppTextStyles.labelLg(),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Archiving makes the project read-only for all members. Deletion permanently removes all tasks and project boards.',
                                style: AppTextStyles.bodySm(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: onDeleteTap,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.errorSoft,
                          ),
                          icon: const Icon(Icons.delete_forever, size: 16),
                          label: Text(
                            'Delete',
                            style: AppTextStyles.labelMd(
                              color: AppColors.errorSoft,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        ElevatedButton.icon(
                          onPressed: isArchived ? null : onArchiveTap,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.surfaceContainerHigh,
                            foregroundColor: isArchived
                                ? AppColors.outline
                                : AppColors.errorSoft,
                            minimumSize: const Size(0, 40),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm,
                            ),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusLg,
                              ),
                            ),
                          ),
                          icon: Icon(
                            isArchived
                                ? Icons.lock_outline
                                : Icons.archive_outlined,
                            size: 16,
                          ),
                          label: Text(
                            isArchived ? 'Project Archived' : 'Archive Project',
                            style: AppTextStyles.labelMd(
                              color: isArchived
                                  ? AppColors.outline
                                  : AppColors.errorSoft,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
