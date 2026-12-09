import '../models/notification_model.dart';

/// Mock notifications feed and preferences matching Module 2 HTML designs.
class MockNotificationService {
  List<NotificationModel> getNotifications() {
    return const [
      NotificationModel(
        id: 'notif-1',
        title: 'New Task Assigned',
        categoryLabel: 'Task Assignment',
        senderName: 'Sarah Chen',
        senderRole: 'Senior Engineering Manager',
        senderBadge: 'v2.0-core',
        senderAvatarAsset: 'assets/images/sarah_chen.png',
        body:
            'Sarah Chen assigned you to “Implement OAuth2 Token Refresh” in SiteRelay Mobile v2.0.',
        detailHeadline:
            'You have been assigned to “Implement OAuth2 Token Refresh”',
        detailBody:
            'Alex, please take ownership of the OAuth2 token refresh flow and PKCE exchange logic for the upcoming v2.0 release. The specs and API contracts have been finalized in Figma and Jira. Let me know if you hit any blockers during the token storage encryption phase.',
        timeAgo: '10m ago',
        fullTimestamp: 'Today, 10:42 AM',
        section: NotificationSection.today,
        type: NotificationType.taskAssigned,
        isUnread: true,
        chipLabel: 'Engineering',
        codeTag: 'PR-449',
        attachments: ['oauth2-pkce-spec.fig', '/auth/token/refresh.yaml'],
        linkedProjectName: 'SiteRelay Mobile v2.0',
        linkedProjectStatus: 'On Track',
        linkedTaskCode: 'SR-1428',
        linkedTaskTitle: 'Implement OAuth2 Token Refresh',
        linkedTaskPriority: 'High Priority',
        linkedTaskDueDate: 'Fri, Oct 27, 2024',
        linkedTaskEffort: '8 Story Points',
      ),
      NotificationModel(
        id: 'notif-2',
        title: 'Added to Project',
        categoryLabel: 'Project Membership',
        senderName: 'David Kim',
        senderRole: 'Platform Architect',
        senderBadge: 'infra-core',
        body:
            'You were added as a Lead Contributor to “Cloud Infrastructure Migration”.',
        detailHeadline:
            'You were added as Lead Contributor on “Cloud Infrastructure Migration”',
        detailBody:
            'You now have write access to cluster rollout milestones, runbooks, and environment telemetry dashboards for the AWS us-west-2 migration.',
        timeAgo: '1h ago',
        fullTimestamp: 'Today, 9:30 AM',
        section: NotificationSection.today,
        type: NotificationType.projectAdded,
        isUnread: true,
        chipLabel: 'Core Infra',
        codeTag: 'AWS us-west-2',
        linkedProjectName: 'Cloud Infrastructure Migration',
        linkedProjectStatus: 'At Risk',
        linkedTaskCode: 'INFRA-302',
        linkedTaskTitle: 'Validate Multi-AZ Failover Readiness',
        linkedTaskPriority: 'High Priority',
        linkedTaskDueDate: 'Dec 01, 2024',
        linkedTaskEffort: '5 Story Points',
      ),
      NotificationModel(
        id: 'notif-3',
        title: 'Deadline Approaching',
        categoryLabel: 'SLA Alert',
        senderName: 'SiteRelay Scheduler',
        senderRole: 'Automated Telemetry',
        senderBadge: 'sla-watch',
        body: 'Task “Update API Gateway Rate Limits” is due today at 5:00 PM.',
        detailHeadline:
            'Deadline approaching for “Update API Gateway Rate Limits”',
        detailBody:
            'This ticket is scheduled for completion today at 5:00 PM. Please update the task status or request a deadline extension if blocked.',
        timeAgo: '3h ago',
        fullTimestamp: 'Today, 7:15 AM',
        section: NotificationSection.today,
        type: NotificationType.deadline,
        isUnread: false,
        chipLabel: 'Due in 2h',
        linkedProjectName: 'Core Infrastructure',
        linkedProjectStatus: 'On Track',
        linkedTaskCode: 'SR-1402',
        linkedTaskTitle: 'Update API Gateway Rate Limits',
        linkedTaskPriority: 'High Priority',
        linkedTaskDueDate: 'Today, 5:00 PM',
        linkedTaskEffort: '3 Story Points',
      ),
      NotificationModel(
        id: 'notif-4',
        title: 'Task Status Updated',
        categoryLabel: 'Task Update',
        senderName: 'Marcus Vance',
        senderRole: 'Staff SRE',
        senderBadge: 'sprint-14',
        body:
            'Marcus Vance marked “Sprint 14 Retrospective Notes” as Completed.',
        detailHeadline:
            'Marcus Vance completed “Sprint 14 Retrospective Notes”',
        detailBody:
            'Action items from Sprint 14 have been published and linked to the Q4 Reliability Backlog.',
        timeAgo: '4:15 PM',
        fullTimestamp: 'Yesterday, 4:15 PM',
        section: NotificationSection.yesterday,
        type: NotificationType.taskStatus,
        isUnread: false,
        linkedProjectName: 'SiteRelay Client',
        linkedProjectStatus: 'On Track',
        linkedTaskCode: 'SR-1391',
        linkedTaskTitle: 'Sprint 14 Retrospective Notes',
        linkedTaskPriority: 'Medium Priority',
        linkedTaskDueDate: 'Yesterday',
        linkedTaskEffort: '2 Story Points',
      ),
      NotificationModel(
        id: 'notif-5',
        title: 'Company Invitation',
        categoryLabel: 'Organization Invite',
        senderName: 'Hyperion Systems',
        senderRole: 'Workspace Governance',
        senderBadge: 'org-invite',
        body: 'Hyperion Systems invited you to join their engineering workspace.',
        detailHeadline: 'Invitation to join Hyperion Systems workspace',
        detailBody:
            'Hyperion Systems has invited you to join as a Project Contributor. Accepting grants access to shared incident relays and project boards.',
        timeAgo: '11:30 AM',
        fullTimestamp: 'Yesterday, 11:30 AM',
        section: NotificationSection.yesterday,
        type: NotificationType.companyInvite,
        isUnread: false,
        hasInviteActions: true,
      ),
      NotificationModel(
        id: 'notif-6',
        title: 'System Maintenance Completed',
        categoryLabel: 'System Telemetry',
        senderName: 'SiteRelay Core Ops',
        senderRole: 'Cluster Health',
        senderBadge: 'us-east-04',
        body:
            'Telemetry cluster us-east-04 maintenance finished with 0 downtime.',
        detailHeadline: 'Cluster us-east-04 maintenance completed',
        detailBody:
            'Scheduled kernel and TLS rotation completed across all 14 telemetry nodes with 100% SLA maintained.',
        timeAgo: '3d ago',
        fullTimestamp: 'Oct 21, 02:00 AM',
        section: NotificationSection.earlier,
        type: NotificationType.system,
        isUnread: false,
        chipLabel: '100% SLA Maintained',
      ),
    ];
  }

  NotificationPreferencesModel getDefaultPreferences() {
    return const NotificationPreferencesModel();
  }
}
