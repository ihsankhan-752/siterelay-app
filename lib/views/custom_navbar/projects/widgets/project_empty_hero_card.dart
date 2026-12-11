import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/buttons/primary_button.dart';

/// Hero empty state card + optional quick setup drawer matching `siterelay_project_empty`.
class ProjectEmptyHeroCard extends StatelessWidget {
  final bool quickDrawerOpen;
  final TextEditingController codenameController;
  final VoidCallback onCreateProjectTap;
  final VoidCallback onCloseQuickDrawer;
  final VoidCallback onInitializeQuickProject;
  final VoidCallback onOpenFullCreateForm;

  const ProjectEmptyHeroCard({
    super.key,
    required this.quickDrawerOpen,
    required this.codenameController,
    required this.onCreateProjectTap,
    required this.onCloseQuickDrawer,
    required this.onInitializeQuickProject,
    required this.onOpenFullCreateForm,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: 144,
                height: 144,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppColors.primary.withValues(alpha: 0.14),
                            AppColors.transparent,
                          ],
                        ),
                      ),
                    ),
                    CustomPaint(
                      size: const Size(144, 144),
                      painter: _EchoRingsPainter(),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.topRight,
                              colors: [
                                AppColors.surfaceContainerHigh,
                                AppColors.primary.withValues(alpha: 0.2),
                              ],
                            ),
                          ),
                          child: const Icon(
                            Icons.folder_open,
                            size: 36,
                            color: AppColors.primary,
                          ),
                        ),
                        Positioned(
                          right: -2,
                          bottom: -2,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryContainer,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 18,
                              color: AppColors.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text('No Projects Yet', style: AppTextStyles.headlineMd()),
              const SizedBox(height: AppSpacing.xs),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 280),
                child: Text(
                  'Create your first project and start organizing your team\'s work, assigning tasks, and tracking sprint velocity in real time.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMd(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                title: 'Create Project',
                leadingIcon: Icons.add_circle_outline,
                backgroundColor: AppColors.primaryContainer,
                foregroundColor: AppColors.onPrimaryContainer,
                height: AppSpacing.inputHeight,
                onPressed: onCreateProjectTap,
              ),
            ],
          ),
        ),
        if (quickDrawerOpen) ...[
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'New Project Quick Setup',
                      style: AppTextStyles.labelLg(),
                    ),
                    IconButton(
                      onPressed: onCloseQuickDrawer,
                      icon: const Icon(
                        Icons.close,
                        size: 18,
                        color: AppColors.onSurfaceVariant,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                TextField(
                  controller: codenameController,
                  style: AppTextStyles.bodyMd(),
                  decoration: InputDecoration(
                    hintText: 'Project codename (e.g. Apollo-Edge)',
                    hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
                    filled: true,
                    fillColor: AppColors.surfaceContainerLowest,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  height: 42,
                  child: ElevatedButton.icon(
                    onPressed: onInitializeQuickProject,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.tertiaryContainer,
                      foregroundColor: AppColors.onTertiary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusLg,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.bolt, size: 16),
                    label: Text(
                      'Initialize Workspace',
                      style: AppTextStyles.labelMd(
                        color: AppColors.onTertiary,
                      ).copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: onOpenFullCreateForm,
                  child: Text(
                    'Open Full Project Form →',
                    style: AppTextStyles.labelMd(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _EchoRingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const radii = [66.0, 52.0, 38.0];
    const opacities = [0.08, 0.16, 0.28];

    for (var i = 0; i < radii.length; i++) {
      final paint = Paint()
        ..color = AppColors.primary.withValues(alpha: opacities[i])
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;

      const dashCount = 36;
      const sweep = (2 * math.pi) / dashCount;
      for (var d = 0; d < dashCount; d++) {
        final start = d * sweep;
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radii[i]),
          start,
          sweep * 0.55,
          false,
          paint,
        );
      }
    }

    final dotPaint = Paint()..style = PaintingStyle.fill;
    dotPaint.color = AppColors.primary.withValues(alpha: 0.6);
    canvas.drawCircle(Offset(center.dx, 6), 2.5, dotPaint);

    dotPaint.color = AppColors.primary.withValues(alpha: 0.4);
    canvas.drawCircle(Offset(size.width - 20, center.dy), 2.0, dotPaint);

    dotPaint.color = AppColors.primary.withValues(alpha: 0.5);
    canvas.drawCircle(Offset(30, size.height - 44), 1.5, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Guidance & Template Gallery cards at bottom of `siterelay_project_empty`.
class ProjectEmptyGuidanceSection extends StatelessWidget {
  final VoidCallback onTemplateGalleryTap;

  const ProjectEmptyGuidanceSection({
    super.key,
    required this.onTemplateGalleryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'ONBOARDING ARCHITECTURE',
              style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant)
                  .copyWith(letterSpacing: 0.8),
            ),
            Text(
              'SITERELAY v2.4',
              style: AppTextStyles.dataMono(
                fontSize: 10,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusMd,
                      ),
                    ),
                    child: const Icon(
                      Icons.help_center_outlined,
                      size: 16,
                      color: AppColors.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'How projects work in SiteRelay',
                      style: AppTextStyles.labelLg(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              const _GuidanceRow(
                icon: Icons.group_work_outlined,
                iconColor: AppColors.primary,
                title: 'Custom team hierarchies',
                subtitle:
                    'Assign dedicated Project Managers, Site Workers, and read-only Client observers.',
              ),
              const SizedBox(height: AppSpacing.md),
              const _GuidanceRow(
                icon: Icons.shield_outlined,
                iconColor: AppColors.secondary,
                title: 'Siloed data boundaries',
                subtitle:
                    'Keep critical infrastructure and security configurations fully isolated between initiatives.',
              ),
              const SizedBox(height: AppSpacing.md),
              const _GuidanceRow(
                icon: Icons.query_stats,
                iconColor: AppColors.tertiary,
                title: 'Live telemetry & milestones',
                subtitle:
                    'Stream synthetic uptime pings, real-time error budgets, and velocity burndowns automatically.',
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Material(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onTemplateGalleryTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: const Icon(
                      Icons.account_tree_outlined,
                      size: 26,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'TEMPLATE GALLERY',
                              style: AppTextStyles.labelSm(
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusDefault,
                                ),
                              ),
                              child: Text(
                                'READY',
                                style: AppTextStyles.dataMono(
                                  fontSize: 10,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Need inspiration? Bootstrap from Kubernetes or Microservices baseline.',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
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
      ],
    );
  }
}

class _GuidanceRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _GuidanceRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.labelMd(color: AppColors.onSurface)
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
