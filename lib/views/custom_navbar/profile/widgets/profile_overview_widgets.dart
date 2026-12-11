import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/profile_settings_model.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';

/// User hero identity card on `siterelay_user_profile`.
class ProfileHeroCard extends StatefulWidget {
  final ProfileSettingsModel profile;
  final VoidCallback onEditProfile;

  const ProfileHeroCard({
    super.key,
    required this.profile,
    required this.onEditProfile,
  });

  @override
  State<ProfileHeroCard> createState() => _ProfileHeroCardState();
}

class _ProfileHeroCardState extends State<ProfileHeroCard> {
  bool _copied = false;

  Future<void> _copyEmail() async {
    await Clipboard.setData(ClipboardData(text: widget.profile.email));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Stack(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      shape: BoxShape.circle,
                    ),
                    child: widget.profile.hasAvatarPhoto
                        ? Text(
                            widget.profile.avatarInitials,
                            style: AppTextStyles.headlineMd(
                              color: AppColors.primary,
                            ),
                          )
                        : const Icon(
                            Icons.person_outline,
                            size: 30,
                            color: AppColors.outline,
                          ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.tertiary,
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: AppColors.surfaceContainerLowest,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Material(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  onTap: widget.onEditProfile,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.edit_outlined,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Edit Profile',
                          style: AppTextStyles.labelMd(
                            color: AppColors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Flexible(
                child: Text(
                  widget.profile.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.headlineSm(),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.verified,
                size: 18,
                color: AppColors.primary,
              ),
            ],
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Flexible(
                child: Text(
                  widget.profile.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
                ),
              ),
              const SizedBox(width: 6),
              InkWell(
                borderRadius: BorderRadius.circular(4),
                onTap: _copyEmail,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    _copied ? Icons.check : Icons.content_copy,
                    size: 15,
                    color: _copied
                        ? AppColors.tertiary
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              if (_copied) ...[
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.tertiaryContainer.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Copied!',
                    style: AppTextStyles.labelSm(color: AppColors.tertiary),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const TelemetryStatusPill(
                label: 'Active Account',
                dotColor: AppColors.tertiary,
                textColor: AppColors.tertiary,
                backgroundColor: AppColors.surfaceContainerLow,
              ),
              Text(
                widget.profile.roleBadge,
                style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 2x2 metrics summary grid on `siterelay_user_profile`.
class ProfileMetricsGrid extends StatelessWidget {
  final int companiesCount;
  final int projectsCount;
  final int tasksCount;
  final int completedCount;

  const ProfileMetricsGrid({
    super.key,
    required this.companiesCount,
    required this.projectsCount,
    required this.tasksCount,
    required this.completedCount,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppSpacing.sm,
      mainAxisSpacing: AppSpacing.sm,
      childAspectRatio: 1.55,
      children: [
        _ProfileMetricTile(
          label: 'COMPANIES',
          icon: Icons.domain,
          iconColor: AppColors.primary,
          value: '$companiesCount',
          unit: 'joined',
          valueColor: AppColors.onSurface,
        ),
        _ProfileMetricTile(
          label: 'PROJECTS',
          icon: Icons.folder_outlined,
          iconColor: AppColors.primary,
          value: '$projectsCount',
          unit: 'active',
          valueColor: AppColors.onSurface,
        ),
        _ProfileMetricTile(
          label: 'TASKS',
          icon: Icons.pending_actions_outlined,
          iconColor: AppColors.secondary,
          value: '$tasksCount',
          unit: 'assigned',
          valueColor: AppColors.secondary,
        ),
        _ProfileMetricTile(
          label: 'COMPLETED',
          icon: Icons.task_alt,
          iconColor: AppColors.tertiary,
          value: '$completedCount',
          unit: 'closed',
          valueColor: AppColors.tertiary,
        ),
      ],
    );
  }
}

class _ProfileMetricTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color iconColor;
  final String value;
  final String unit;
  final Color valueColor;

  const _ProfileMetricTile({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.unit,
    required this.valueColor,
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
              ),
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Icon(icon, size: 16, color: iconColor),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: AppTextStyles.headlineMd(color: valueColor),
              ),
              const SizedBox(width: 6),
              Text(
                unit,
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Grouped menu card shared across `UserProfileScreen` and `AccountSettingsScreen`.
class ProfileMenuSection extends StatelessWidget {
  final String sectionTitle;
  final Widget? trailingHeader;
  final List<Widget> children;

  const ProfileMenuSection({
    super.key,
    required this.sectionTitle,
    this.trailingHeader,
    required this.children,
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
                sectionTitle.toUpperCase(),
                style: AppTextStyles.labelSm(color: AppColors.outline),
              ),
              ?trailingHeader,
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(children: children),
        ),
      ],
    );
  }
}

/// Single navigation row inside `ProfileMenuSection`.
class ProfileMenuRowTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color? iconBgColor;
  final String title;
  final Color? titleColor;
  final String? subtitle;
  final Widget? trailingBadge;
  final IconData trailingIcon;
  final Color? trailingIconColor;
  final VoidCallback onTap;
  final bool showDivider;

  const ProfileMenuRowTile({
    super.key,
    required this.icon,
    this.iconColor = AppColors.primary,
    this.iconBgColor,
    required this.title,
    this.titleColor,
    this.subtitle,
    this.trailingBadge,
    this.trailingIcon = Icons.chevron_right,
    this.trailingIconColor,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: 14,
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: iconBgColor ?? AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Icon(icon, size: 20, color: iconColor),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelLg(
                          color: titleColor ?? AppColors.onSurface,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                if (trailingBadge != null) ...[
                  const SizedBox(width: AppSpacing.xs),
                  trailingBadge!,
                ],
                const SizedBox(width: 4),
                Icon(
                  trailingIcon,
                  size: 20,
                  color: trailingIconColor ?? AppColors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          const Divider(
            height: 1,
            indent: AppSpacing.lg,
            endIndent: AppSpacing.lg,
            color: AppColors.surfaceContainerLow,
          ),
      ],
    );
  }
}
