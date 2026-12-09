/// Lifecycle review status for a SiteRelay progress report.
enum ProgressReportStatus {
  draft,
  submitted,
  revisionRequested,
  approved,
  rejected,
}

/// Historical revision or review checkpoint recorded on a progress report.
class ProgressReportRevision {
  final String id;
  final String versionTag;
  final String authorName;
  final String authorInitials;
  final String authorRole;
  final String timestampLabel;
  final String actionLabel;
  final String comment;
  final int completionPercent;
  final int? previousPercent;
  final List<String> flaggedSections;
  final ProgressReportStatus status;

  const ProgressReportRevision({
    required this.id,
    required this.versionTag,
    required this.authorName,
    required this.authorInitials,
    required this.authorRole,
    required this.timestampLabel,
    required this.actionLabel,
    required this.comment,
    required this.completionPercent,
    this.previousPercent,
    this.flaggedSections = const [],
    required this.status,
  });
}

/// Core progress report entity powering Module 6 screens.
class ProgressReportModel {
  final String id;
  final String code;
  final String title;
  final String projectId;
  final String projectName;
  final String companyName;
  final String sprintLabel;
  final String periodLabel;
  final String periodFullLabel;
  final ProgressReportStatus status;
  final String versionTag;
  final int completionPercent;
  final String weeklyDeltaLabel;
  final String authorName;
  final String authorInitials;
  final String authorRole;
  final String reviewerName;
  final String reviewerInitials;
  final String reviewerRole;
  final List<String> accomplishments;
  final String challengesNote;
  final String? challengeDelayBadge;
  final List<String> nextSteps;
  final String? reviewerFeedback;
  final String? submissionNote;
  final List<String> flaggedSections;
  final String? requestedDeadlineLabel;
  final String footerLeftLabel;
  final String footerRightLabel;
  final String lastUpdatedLabel;
  final List<ProgressReportRevision> revisions;

  const ProgressReportModel({
    required this.id,
    required this.code,
    required this.title,
    required this.projectId,
    required this.projectName,
    required this.companyName,
    required this.sprintLabel,
    required this.periodLabel,
    required this.periodFullLabel,
    required this.status,
    required this.versionTag,
    required this.completionPercent,
    required this.weeklyDeltaLabel,
    required this.authorName,
    required this.authorInitials,
    required this.authorRole,
    required this.reviewerName,
    required this.reviewerInitials,
    required this.reviewerRole,
    required this.accomplishments,
    required this.challengesNote,
    this.challengeDelayBadge,
    required this.nextSteps,
    this.reviewerFeedback,
    this.submissionNote,
    this.flaggedSections = const [],
    this.requestedDeadlineLabel,
    required this.footerLeftLabel,
    required this.footerRightLabel,
    required this.lastUpdatedLabel,
    this.revisions = const [],
  });

  ProgressReportModel copyWith({
    String? title,
    String? projectId,
    String? projectName,
    String? companyName,
    String? sprintLabel,
    String? periodLabel,
    String? periodFullLabel,
    ProgressReportStatus? status,
    String? versionTag,
    int? completionPercent,
    String? weeklyDeltaLabel,
    List<String>? accomplishments,
    String? challengesNote,
    String? challengeDelayBadge,
    List<String>? nextSteps,
    String? reviewerFeedback,
    String? submissionNote,
    List<String>? flaggedSections,
    String? requestedDeadlineLabel,
    String? footerLeftLabel,
    String? footerRightLabel,
    String? lastUpdatedLabel,
    List<ProgressReportRevision>? revisions,
  }) {
    return ProgressReportModel(
      id: id,
      code: code,
      title: title ?? this.title,
      projectId: projectId ?? this.projectId,
      projectName: projectName ?? this.projectName,
      companyName: companyName ?? this.companyName,
      sprintLabel: sprintLabel ?? this.sprintLabel,
      periodLabel: periodLabel ?? this.periodLabel,
      periodFullLabel: periodFullLabel ?? this.periodFullLabel,
      status: status ?? this.status,
      versionTag: versionTag ?? this.versionTag,
      completionPercent: completionPercent ?? this.completionPercent,
      weeklyDeltaLabel: weeklyDeltaLabel ?? this.weeklyDeltaLabel,
      authorName: authorName,
      authorInitials: authorInitials,
      authorRole: authorRole,
      reviewerName: reviewerName,
      reviewerInitials: reviewerInitials,
      reviewerRole: reviewerRole,
      accomplishments: accomplishments ?? this.accomplishments,
      challengesNote: challengesNote ?? this.challengesNote,
      challengeDelayBadge: challengeDelayBadge ?? this.challengeDelayBadge,
      nextSteps: nextSteps ?? this.nextSteps,
      reviewerFeedback: reviewerFeedback ?? this.reviewerFeedback,
      submissionNote: submissionNote ?? this.submissionNote,
      flaggedSections: flaggedSections ?? this.flaggedSections,
      requestedDeadlineLabel:
          requestedDeadlineLabel ?? this.requestedDeadlineLabel,
      footerLeftLabel: footerLeftLabel ?? this.footerLeftLabel,
      footerRightLabel: footerRightLabel ?? this.footerRightLabel,
      lastUpdatedLabel: lastUpdatedLabel ?? this.lastUpdatedLabel,
      revisions: revisions ?? this.revisions,
    );
  }
}
