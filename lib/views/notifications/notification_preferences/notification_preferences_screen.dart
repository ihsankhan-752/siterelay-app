import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/notification_model.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/notification_preference_tile.dart';

/// Notification delivery channels and event trigger toggles (`siterelay_notification_preferences`).
class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() =>
      _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState
    extends State<NotificationPreferencesScreen> {
  NotificationPreferencesModel _preferences =
      const NotificationPreferencesModel();

  void _togglePreference(NotificationPreferenceKey key, String label) {
    final NotificationPreferencesModel updated;
    final bool nextValue;

    switch (key) {
      case NotificationPreferenceKey.inAppPush:
        nextValue = !_preferences.inAppPush;
        updated = _preferences.copyWith(inAppPush: nextValue);
      case NotificationPreferenceKey.emailDigest:
        nextValue = !_preferences.emailDigest;
        updated = _preferences.copyWith(emailDigest: nextValue);
      case NotificationPreferenceKey.criticalDispatch:
        nextValue = !_preferences.criticalDispatch;
        updated = _preferences.copyWith(criticalDispatch: nextValue);
      case NotificationPreferenceKey.taskAssigned:
        nextValue = !_preferences.taskAssigned;
        updated = _preferences.copyWith(taskAssigned: nextValue);
      case NotificationPreferenceKey.taskStatusChanged:
        nextValue = !_preferences.taskStatusChanged;
        updated = _preferences.copyWith(taskStatusChanged: nextValue);
      case NotificationPreferenceKey.projectUpdates:
        nextValue = !_preferences.projectUpdates;
        updated = _preferences.copyWith(projectUpdates: nextValue);
      case NotificationPreferenceKey.companyInvitations:
        nextValue = !_preferences.companyInvitations;
        updated = _preferences.copyWith(companyInvitations: nextValue);
      case NotificationPreferenceKey.upcomingDeadlines:
        nextValue = !_preferences.upcomingDeadlines;
        updated = _preferences.copyWith(upcomingDeadlines: nextValue);
      case NotificationPreferenceKey.generalAnnouncements:
        nextValue = !_preferences.generalAnnouncements;
        updated = _preferences.copyWith(generalAnnouncements: nextValue);
      case NotificationPreferenceKey.nightShiftSuppression:
        nextValue = !_preferences.nightShiftSuppression;
        updated = _preferences.copyWith(nightShiftSuppression: nextValue);
    }

    setState(() => _preferences = updated);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text('$label ${nextValue ? 'enabled' : 'disabled'}'),
        ),
      );
  }

  void _toggleInAppPush(bool _) => _togglePreference(
    NotificationPreferenceKey.inAppPush,
    'In-app push notifications',
  );

  void _toggleEmailDigest(bool _) => _togglePreference(
    NotificationPreferenceKey.emailDigest,
    'Daily email summary',
  );

  void _toggleCriticalDispatch(bool _) => _togglePreference(
    NotificationPreferenceKey.criticalDispatch,
    'Instant critical dispatch',
  );

  void _toggleTaskAssigned(bool _) => _togglePreference(
    NotificationPreferenceKey.taskAssigned,
    'Task assigned to me',
  );

  void _toggleTaskStatusChanged(bool _) => _togglePreference(
    NotificationPreferenceKey.taskStatusChanged,
    'Task status changed',
  );

  void _toggleProjectUpdates(bool _) => _togglePreference(
    NotificationPreferenceKey.projectUpdates,
    'Project updates',
  );

  void _toggleCompanyInvitations(bool _) => _togglePreference(
    NotificationPreferenceKey.companyInvitations,
    'Company invitations',
  );

  void _toggleUpcomingDeadlines(bool _) => _togglePreference(
    NotificationPreferenceKey.upcomingDeadlines,
    'Upcoming deadlines',
  );

  void _toggleGeneralAnnouncements(bool _) => _togglePreference(
    NotificationPreferenceKey.generalAnnouncements,
    'General announcements',
  );

  void _toggleNightShiftSuppression() => _togglePreference(
    NotificationPreferenceKey.nightShiftSuppression,
    'Night Shift Suppression',
  );

  @override
  Widget build(BuildContext context) {
    final prefs = _preferences;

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
                            onChanged: _toggleInAppPush,
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.mark_email_read_outlined,
                            title: 'Email digest & summaries',
                            subtitle:
                                'Daily briefing of open tasks and sprint status at 08:00 AM UTC',
                            value: prefs.emailDigest,
                            onChanged: _toggleEmailDigest,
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
                            onChanged: _toggleCriticalDispatch,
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
                            onChanged: _toggleTaskAssigned,
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.published_with_changes_outlined,
                            title: 'Task status changed',
                            subtitle:
                                'Push when a task you are assigned to or watching changes state',
                            value: prefs.taskStatusChanged,
                            onChanged: _toggleTaskStatusChanged,
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.layers_outlined,
                            title: 'Project updates',
                            subtitle:
                                'Milestones reached, sprint phase transitions, member changes',
                            value: prefs.projectUpdates,
                            onChanged: _toggleProjectUpdates,
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.group_add_outlined,
                            title: 'Company invitations',
                            subtitle:
                                'Incoming invitations and organization role shifts',
                            value: prefs.companyInvitations,
                            onChanged: _toggleCompanyInvitations,
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.timer_outlined,
                            title: 'Upcoming task deadlines',
                            subtitle:
                                'Alerts 24h and 1h prior to ticket target completion',
                            value: prefs.upcomingDeadlines,
                            onChanged: _toggleUpcomingDeadlines,
                          ),
                          const Divider(indent: 16, endIndent: 16),
                          NotificationPreferenceTile(
                            icon: Icons.campaign_outlined,
                            title: 'General announcements',
                            subtitle:
                                'Platform telemetry maintenance and product release notes',
                            value: prefs.generalAnnouncements,
                            onChanged: _toggleGeneralAnnouncements,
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
                        onTap: _toggleNightShiftSuppression,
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
