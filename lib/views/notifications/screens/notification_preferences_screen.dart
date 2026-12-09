import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/notification_controller.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/notification_preference_tile.dart';

/// Notification delivery channels and event trigger toggles (`siterelay_notification_preferences`).
class NotificationPreferencesScreen extends StatelessWidget {
  const NotificationPreferencesScreen({super.key});

  void _toggleWithFeedback(
    BuildContext context,
    NotificationController controller,
    NotificationPreferenceKey key,
    String label,
    bool nextValue,
  ) {
    controller.togglePreference(key);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text('$label ${nextValue ? 'enabled' : 'disabled'}'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<NotificationController>();
    final prefs = controller.preferences;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Notification Preferences',
              showBackButton: true,
            ),
            Expanded(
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
                    Text(
                      'Configure which events trigger push alerts and email summaries.',
                      style: AppTextStyles.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    const TelemetryStatusPill(
                      label: 'PROFILE: SRE ON-CALL',
                      dotColor: AppColors.tertiary,
                      textColor: AppColors.tertiary,
                      backgroundColor: AppColors.surfaceContainerLow,
                      useMonospace: false,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.hub,
                              size: 18,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'DELIVERY CHANNELS',
                              style: AppTextStyles.labelMd(
                                color: AppColors.onSurfaceVariant,
                              ).copyWith(letterSpacing: 0.8),
                            ),
                          ],
                        ),
                        Text(
                          '${prefs.activeChannelsCount} Active',
                          style: AppTextStyles.labelSm(color: AppColors.outline),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          NotificationPreferenceTile(
                            icon: Icons.notifications_active_outlined,
                            title: 'In-app push notifications',
                            subtitle:
                                'Real-time push notifications delivered directly to this device',
                            value: prefs.inAppPush,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.inAppPush,
                              'In-app push notifications',
                              val,
                            ),
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.mark_email_read_outlined,
                            title: 'Email digest & summaries',
                            subtitle:
                                'Daily briefing of open tasks and sprint status at 08:00 AM UTC',
                            value: prefs.emailDigest,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.emailDigest,
                              'Daily email summary',
                              val,
                            ),
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.bolt,
                            title: 'Instant critical dispatch',
                            subtitle:
                                'Urgent bypass email routing for high-impact task blockers',
                            badgeLabel: 'SEV-1',
                            isCritical: true,
                            value: prefs.criticalDispatch,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.criticalDispatch,
                              'Instant critical dispatch',
                              val,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.tune,
                              size: 18,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'EVENT TRIGGERS',
                              style: AppTextStyles.labelMd(
                                color: AppColors.onSurfaceVariant,
                              ).copyWith(letterSpacing: 0.8),
                            ),
                          ],
                        ),
                        Text(
                          'Quick Setup',
                          style: AppTextStyles.labelSm(color: AppColors.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          NotificationPreferenceTile(
                            icon: Icons.assignment_ind_outlined,
                            title: 'Task assigned to me',
                            subtitle:
                                'Push when a project manager or teammate assigns you a task',
                            value: prefs.taskAssigned,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.taskAssigned,
                              'Task assigned to me',
                              val,
                            ),
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.published_with_changes_outlined,
                            title: 'Task status changed',
                            subtitle:
                                'Push when a task you are assigned to or watching changes state',
                            value: prefs.taskStatusChanged,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.taskStatusChanged,
                              'Task status changed',
                              val,
                            ),
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.layers_outlined,
                            title: 'Project updates',
                            subtitle:
                                'Milestones reached, sprint phase transitions, member changes',
                            value: prefs.projectUpdates,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.projectUpdates,
                              'Project updates',
                              val,
                            ),
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.group_add_outlined,
                            title: 'Company invitations',
                            subtitle:
                                'Incoming invitations and organization role shifts',
                            value: prefs.companyInvitations,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.companyInvitations,
                              'Company invitations',
                              val,
                            ),
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.timer_outlined,
                            title: 'Upcoming task deadlines',
                            subtitle:
                                'Alerts 24h and 1h prior to ticket target completion',
                            value: prefs.upcomingDeadlines,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.upcomingDeadlines,
                              'Upcoming deadlines',
                              val,
                            ),
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.campaign_outlined,
                            title: 'General announcements',
                            subtitle:
                                'Platform telemetry maintenance and product release notes',
                            value: prefs.generalAnnouncements,
                            onChanged: (val) => _toggleWithFeedback(
                              context,
                              controller,
                              NotificationPreferenceKey.generalAnnouncements,
                              'General announcements',
                              val,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Material(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                        onTap: () => _toggleWithFeedback(
                          context,
                          controller,
                          NotificationPreferenceKey.nightShiftSuppression,
                          'Night Shift Suppression',
                          !prefs.nightShiftSuppression,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: AppColors.secondaryContainer
                                      .withValues(alpha: 0.4),
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusLg,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.bedtime_outlined,
                                  size: 20,
                                  color: AppColors.secondary,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Night Shift Suppression',
                                      style: AppTextStyles.labelLg(),
                                    ),
                                    Text(
                                      prefs.nightShiftSuppression
                                          ? 'Mute non-SEV-1 alerts from 22:00 to 07:00'
                                          : 'Quiet hours disabled',
                                      style: AppTextStyles.bodySm(),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right,
                                color: AppColors.outline,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm + 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.cloud_done,
                            size: 16,
                            color: AppColors.tertiary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Text(
                              'Preferences synchronize automatically across all your devices.',
                              style: AppTextStyles.bodySm(),
                            ),
                          ),
                        ],
                      ),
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
