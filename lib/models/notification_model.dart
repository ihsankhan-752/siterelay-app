/// Filter options for the Notifications inbox.
enum NotificationFilter { all, unread }

/// Preference toggle keys for notification settings.
enum NotificationPreferenceKey {
  inAppPush,
  emailDigest,
  criticalDispatch,
  taskAssigned,
  taskStatusChanged,
  projectUpdates,
  companyInvitations,
  upcomingDeadlines,
  generalAnnouncements,
  nightShiftSuppression,
}

/// Category type for notification styling and icon selection.
enum NotificationType {
  taskAssigned,
  projectAdded,
  deadline,
  taskStatus,
  companyInvite,
  system,
}

/// Chronological feed bucket for Notifications list.
enum NotificationSection { today, yesterday, earlier }

/// Notification item model covering inbox feed and detailed notification view.
class NotificationModel {
  final String id;
  final String title;
  final String categoryLabel;
  final String senderName;
  final String senderRole;
  final String senderBadge;
  final String? senderAvatarAsset;
  final String body;
  final String detailHeadline;
  final String detailBody;
  final String timeAgo;
  final String fullTimestamp;
  final NotificationSection section;
  final NotificationType type;
  final bool isUnread;
  final String? chipLabel;
  final String? codeTag;
  final List<String> attachments;
  final String? linkedProjectName;
  final String? linkedProjectStatus;
  final String? linkedTaskCode;
  final String? linkedTaskTitle;
  final String? linkedTaskPriority;
  final String? linkedTaskDueDate;
  final String? linkedTaskEffort;
  final bool hasInviteActions;
  final bool? inviteAccepted;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.categoryLabel,
    required this.senderName,
    required this.senderRole,
    required this.senderBadge,
    this.senderAvatarAsset,
    required this.body,
    required this.detailHeadline,
    required this.detailBody,
    required this.timeAgo,
    required this.fullTimestamp,
    required this.section,
    required this.type,
    required this.isUnread,
    this.chipLabel,
    this.codeTag,
    this.attachments = const [],
    this.linkedProjectName,
    this.linkedProjectStatus,
    this.linkedTaskCode,
    this.linkedTaskTitle,
    this.linkedTaskPriority,
    this.linkedTaskDueDate,
    this.linkedTaskEffort,
    this.hasInviteActions = false,
    this.inviteAccepted,
  });

  NotificationModel copyWith({
    bool? isUnread,
    bool? inviteAccepted,
    bool clearInviteActions = false,
  }) {
    return NotificationModel(
      id: id,
      title: title,
      categoryLabel: categoryLabel,
      senderName: senderName,
      senderRole: senderRole,
      senderBadge: senderBadge,
      senderAvatarAsset: senderAvatarAsset,
      body: body,
      detailHeadline: detailHeadline,
      detailBody: detailBody,
      timeAgo: timeAgo,
      fullTimestamp: fullTimestamp,
      section: section,
      type: type,
      isUnread: isUnread ?? this.isUnread,
      chipLabel: chipLabel,
      codeTag: codeTag,
      attachments: attachments,
      linkedProjectName: linkedProjectName,
      linkedProjectStatus: linkedProjectStatus,
      linkedTaskCode: linkedTaskCode,
      linkedTaskTitle: linkedTaskTitle,
      linkedTaskPriority: linkedTaskPriority,
      linkedTaskDueDate: linkedTaskDueDate,
      linkedTaskEffort: linkedTaskEffort,
      hasInviteActions: clearInviteActions ? false : hasInviteActions,
      inviteAccepted: inviteAccepted ?? this.inviteAccepted,
    );
  }
}

/// User notification channel and trigger preferences.
class NotificationPreferencesModel {
  final bool inAppPush;
  final bool emailDigest;
  final bool criticalDispatch;
  final bool taskAssigned;
  final bool taskStatusChanged;
  final bool projectUpdates;
  final bool companyInvitations;
  final bool upcomingDeadlines;
  final bool generalAnnouncements;
  final bool nightShiftSuppression;

  const NotificationPreferencesModel({
    this.inAppPush = true,
    this.emailDigest = false,
    this.criticalDispatch = true,
    this.taskAssigned = true,
    this.taskStatusChanged = true,
    this.projectUpdates = true,
    this.companyInvitations = true,
    this.upcomingDeadlines = true,
    this.generalAnnouncements = false,
    this.nightShiftSuppression = true,
  });

  int get activeChannelsCount =>
      (inAppPush ? 1 : 0) + (emailDigest ? 1 : 0) + (criticalDispatch ? 1 : 0);

  NotificationPreferencesModel copyWith({
    bool? inAppPush,
    bool? emailDigest,
    bool? criticalDispatch,
    bool? taskAssigned,
    bool? taskStatusChanged,
    bool? projectUpdates,
    bool? companyInvitations,
    bool? upcomingDeadlines,
    bool? generalAnnouncements,
    bool? nightShiftSuppression,
  }) {
    return NotificationPreferencesModel(
      inAppPush: inAppPush ?? this.inAppPush,
      emailDigest: emailDigest ?? this.emailDigest,
      criticalDispatch: criticalDispatch ?? this.criticalDispatch,
      taskAssigned: taskAssigned ?? this.taskAssigned,
      taskStatusChanged: taskStatusChanged ?? this.taskStatusChanged,
      projectUpdates: projectUpdates ?? this.projectUpdates,
      companyInvitations: companyInvitations ?? this.companyInvitations,
      upcomingDeadlines: upcomingDeadlines ?? this.upcomingDeadlines,
      generalAnnouncements: generalAnnouncements ?? this.generalAnnouncements,
      nightShiftSuppression:
          nightShiftSuppression ?? this.nightShiftSuppression,
    );
  }
}
