import 'package:flutter/foundation.dart';

import '../models/progress_report_model.dart';
import '../services/mock_progress_report_service.dart';

/// Frontend-only state controller for Module 6 Progress Reports.
class ProgressReportController extends ChangeNotifier {
  final MockProgressReportService _service;
  final List<ProgressReportModel> _reports;
  String _selectedReportId = '';
  ProgressReportStatus? _statusFilter;
  String? _projectIdFilter;
  String _searchQuery = '';
  int _nextWeekNumber = 45;

  ProgressReportController({MockProgressReportService? service})
      : _service = service ?? MockProgressReportService(),
        _reports = [] {
    _reports.addAll(_service.getInitialReports());
    if (_reports.isNotEmpty) {
      _selectedReportId = _reports.first.id;
    }
  }

  List<ProgressReportModel> get reports => List.unmodifiable(_reports);
  ProgressReportStatus? get statusFilter => _statusFilter;
  String? get projectIdFilter => _projectIdFilter;
  String get searchQuery => _searchQuery;

  int get averageCompletionPercent {
    if (_reports.isEmpty) return 0;
    final total = _reports.fold<int>(0, (sum, r) => sum + r.completionPercent);
    return (total / _reports.length).round();
  }

  ProgressReportModel? get selectedReport {
    if (_reports.isEmpty) return null;
    for (final report in _reports) {
      if (report.id == _selectedReportId) return report;
    }
    return _reports.first;
  }

  List<ProgressReportModel> get filteredReports {
    final q = _searchQuery.trim().toLowerCase();
    return _reports.where((report) {
      final matchesStatus =
          _statusFilter == null || report.status == _statusFilter;
      final matchesProject =
          _projectIdFilter == null || report.projectId == _projectIdFilter;
      final matchesQuery = q.isEmpty ||
          report.title.toLowerCase().contains(q) ||
          report.code.toLowerCase().contains(q) ||
          report.projectName.toLowerCase().contains(q) ||
          report.authorName.toLowerCase().contains(q);
      return matchesStatus && matchesProject && matchesQuery;
    }).toList();
  }

  int countByStatus(ProgressReportStatus? status) {
    if (status == null) return _reports.length;
    return _reports.where((r) => r.status == status).length;
  }

  ProgressReportModel? getById(String id) {
    for (final report in _reports) {
      if (report.id == id) return report;
    }
    return null;
  }

  void selectReport(String id) {
    if (_selectedReportId == id) return;
    _selectedReportId = id;
    notifyListeners();
  }

  void setStatusFilter(ProgressReportStatus? status) {
    _statusFilter = status;
    notifyListeners();
  }

  void setProjectFilter(String? projectId) {
    _projectIdFilter = projectId;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void resetFilters() {
    _statusFilter = null;
    _projectIdFilter = null;
    _searchQuery = '';
    notifyListeners();
  }

  String generateNextReportCode() => 'PR-2024-W$_nextWeekNumber';

  ProgressReportModel createReport({
    required String projectId,
    required String projectName,
    required String companyName,
    required String sprintLabel,
    required String periodLabel,
    required String title,
    required int completionPercent,
    required List<String> accomplishments,
    required String challengesNote,
    required List<String> nextSteps,
    bool saveAsDraft = true,
    String authorName = 'Sarah Chen (PM)',
    String authorInitials = 'SC',
  }) {
    final code = generateNextReportCode();
    final id = 'rep_w$_nextWeekNumber';
    _nextWeekNumber++;

    final initialStatus = saveAsDraft
        ? ProgressReportStatus.draft
        : ProgressReportStatus.submitted;

    final report = ProgressReportModel(
      id: id,
      code: code,
      title: title,
      projectId: projectId,
      projectName: projectName,
      companyName: companyName,
      sprintLabel: sprintLabel,
      periodLabel: periodLabel,
      periodFullLabel: '$periodLabel, 2024',
      status: initialStatus,
      versionTag: 'v1.0',
      completionPercent: completionPercent,
      weeklyDeltaLabel: '+10% wk',
      authorName: authorName,
      authorInitials: authorInitials,
      authorRole: 'Project Manager',
      reviewerName: 'Alex Morgan',
      reviewerInitials: 'AM',
      reviewerRole: 'Company Admin',
      accomplishments: accomplishments,
      challengesNote: challengesNote.isEmpty
          ? 'No active blockers reported for this cycle.'
          : challengesNote,
      challengeDelayBadge:
          challengesNote.trim().isNotEmpty ? 'Logged Risk' : null,
      nextSteps: nextSteps,
      footerLeftLabel:
          saveAsDraft ? 'Saved locally just now' : authorName,
      footerRightLabel:
          saveAsDraft ? 'Continue Editing ->' : 'Pending Admin Review',
      lastUpdatedLabel: '1 revision • Updated just now',
      revisions: [
        ProgressReportRevision(
          id: 'rev_${id}_1',
          versionTag: 'v1.0',
          authorName: authorName,
          authorInitials: authorInitials,
          authorRole: 'Project Manager',
          timestampLabel: 'Just now',
          actionLabel:
              saveAsDraft ? 'Draft Saved Locally' : 'Submitted for Review',
          comment: 'Report created for $projectName ($periodLabel).',
          completionPercent: completionPercent,
          status: initialStatus,
        ),
      ],
    );

    _reports.insert(0, report);
    _selectedReportId = report.id;
    notifyListeners();
    return report;
  }

  void updateDraft({
    required String reportId,
    required String projectId,
    required String projectName,
    required String companyName,
    required String sprintLabel,
    required String periodLabel,
    required String title,
    required int completionPercent,
    required List<String> accomplishments,
    required String challengesNote,
    required List<String> nextSteps,
  }) {
    final index = _reports.indexWhere((r) => r.id == reportId);
    if (index == -1) return;
    final current = _reports[index];

    final newRevision = ProgressReportRevision(
      id: 'rev_${reportId}_${current.revisions.length + 1}',
      versionTag: current.versionTag,
      authorName: current.authorName,
      authorInitials: current.authorInitials,
      authorRole: current.authorRole,
      timestampLabel: 'Just now',
      actionLabel: 'Draft Updated',
      comment: 'Updated milestone completion ($completionPercent%) and notes.',
      completionPercent: completionPercent,
      status: current.status,
    );

    _reports[index] = current.copyWith(
      projectId: projectId,
      projectName: projectName,
      companyName: companyName,
      sprintLabel: sprintLabel,
      periodLabel: periodLabel,
      periodFullLabel: '$periodLabel, 2024',
      title: title,
      completionPercent: completionPercent,
      accomplishments: accomplishments,
      challengesNote: challengesNote,
      nextSteps: nextSteps,
      footerLeftLabel: 'Saved locally just now',
      footerRightLabel: 'Continue Editing ->',
      lastUpdatedLabel:
          '${current.revisions.length + 1} revisions • Updated just now',
      revisions: [newRevision, ...current.revisions],
    );
    notifyListeners();
  }

  void submitForReview({
    required String reportId,
    String? submissionNote,
  }) {
    final index = _reports.indexWhere((r) => r.id == reportId);
    if (index == -1) return;
    final current = _reports[index];

    final newRevision = ProgressReportRevision(
      id: 'rev_${reportId}_${current.revisions.length + 1}',
      versionTag: current.versionTag,
      authorName: current.authorName,
      authorInitials: current.authorInitials,
      authorRole: current.authorRole,
      timestampLabel: 'Just now',
      actionLabel: 'Submitted for Review',
      comment: (submissionNote != null && submissionNote.trim().isNotEmpty)
          ? submissionNote.trim()
          : 'Submitted weekly milestone report to ${current.reviewerName}.',
      completionPercent: current.completionPercent,
      status: ProgressReportStatus.submitted,
    );

    _reports[index] = current.copyWith(
      status: ProgressReportStatus.submitted,
      submissionNote: submissionNote,
      footerLeftLabel: current.authorName,
      footerRightLabel: 'Pending Admin Review',
      lastUpdatedLabel:
          '${current.revisions.length + 1} revisions • Submitted just now',
      revisions: [newRevision, ...current.revisions],
    );
    _selectedReportId = reportId;
    notifyListeners();
  }

  String _bumpMinorVersion(String versionTag) {
    final cleaned = versionTag.replaceFirst('v', '');
    final parts = cleaned.split('.');
    final major = int.tryParse(parts.isNotEmpty ? parts[0] : '1') ?? 1;
    final minor = int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0;
    return 'v$major.${minor + 1}';
  }

  String _bumpMajorVersion(String versionTag) {
    final cleaned = versionTag.replaceFirst('v', '');
    final parts = cleaned.split('.');
    final major = int.tryParse(parts.isNotEmpty ? parts[0] : '1') ?? 1;
    return 'v${major + 1}.0';
  }

  void approveReport({
    required String reportId,
    String? comment,
  }) {
    final index = _reports.indexWhere((r) => r.id == reportId);
    if (index == -1) return;
    final current = _reports[index];

    final reviewComment = (comment != null && comment.trim().isNotEmpty)
        ? comment.trim()
        : 'Verified sprint metrics and deliverables. Approved for executive summary.';

    final newRevision = ProgressReportRevision(
      id: 'rev_${reportId}_${current.revisions.length + 1}',
      versionTag: current.versionTag,
      authorName: 'Alex Morgan (Admin)',
      authorInitials: 'AM',
      authorRole: 'Company Admin',
      timestampLabel: 'Just now',
      actionLabel: 'Approved',
      comment: reviewComment,
      completionPercent: current.completionPercent,
      status: ProgressReportStatus.approved,
    );

    _reports[index] = current.copyWith(
      status: ProgressReportStatus.approved,
      reviewerFeedback: reviewComment,
      footerLeftLabel: 'Approved by Alex Morgan',
      footerRightLabel: 'Just now',
      lastUpdatedLabel:
          '${current.revisions.length + 1} revisions • Approved just now',
      revisions: [newRevision, ...current.revisions],
    );
    _selectedReportId = reportId;
    notifyListeners();
  }

  void rejectReport({
    required String reportId,
    String? reason,
  }) {
    final index = _reports.indexWhere((r) => r.id == reportId);
    if (index == -1) return;
    final current = _reports[index];

    final rejectionNote = (reason != null && reason.trim().isNotEmpty)
        ? reason.trim()
        : 'Missing QA sign-off metrics or incomplete verification evidence.';

    final newRevision = ProgressReportRevision(
      id: 'rev_${reportId}_${current.revisions.length + 1}',
      versionTag: current.versionTag,
      authorName: 'Alex Morgan (Admin)',
      authorInitials: 'AM',
      authorRole: 'Company Admin',
      timestampLabel: 'Just now',
      actionLabel: 'Rejected',
      comment: rejectionNote,
      completionPercent: current.completionPercent,
      status: ProgressReportStatus.rejected,
    );

    _reports[index] = current.copyWith(
      status: ProgressReportStatus.rejected,
      reviewerFeedback: rejectionNote,
      footerLeftLabel: rejectionNote,
      footerRightLabel: 'Just now',
      lastUpdatedLabel:
          '${current.revisions.length + 1} revisions • Rejected just now',
      revisions: [newRevision, ...current.revisions],
    );
    _selectedReportId = reportId;
    notifyListeners();
  }

  void requestRevision({
    required String reportId,
    required List<String> flaggedSections,
    required String reasonTag,
    required String feedback,
    required String deadlineLabel,
  }) {
    final index = _reports.indexWhere((r) => r.id == reportId);
    if (index == -1) return;
    final current = _reports[index];
    final nextVersion = _bumpMinorVersion(current.versionTag);

    final newRevision = ProgressReportRevision(
      id: 'rev_${reportId}_${current.revisions.length + 1}',
      versionTag: nextVersion,
      authorName: 'Alex Morgan (Admin)',
      authorInitials: 'AM',
      authorRole: 'Company Admin',
      timestampLabel: 'Just now',
      actionLabel: 'Revision Requested',
      comment: '[$reasonTag] $feedback',
      completionPercent: current.completionPercent,
      flaggedSections: flaggedSections,
      status: ProgressReportStatus.revisionRequested,
    );

    _reports[index] = current.copyWith(
      status: ProgressReportStatus.revisionRequested,
      versionTag: nextVersion,
      flaggedSections: flaggedSections,
      requestedDeadlineLabel: deadlineLabel,
      reviewerFeedback: 'Alex Morgan: "$feedback"',
      footerLeftLabel: 'Action Required • $nextVersion',
      footerRightLabel: 'Resubmit ->',
      lastUpdatedLabel:
          '${current.revisions.length + 1} revisions • Revision requested just now',
      revisions: [newRevision, ...current.revisions],
    );
    _selectedReportId = reportId;
    notifyListeners();
  }

  void resubmitRevisedReport({
    required String reportId,
    required int completionPercent,
    required List<String> accomplishments,
    required List<String> nextSteps,
    required String responseNote,
    bool saveDraftOnly = false,
  }) {
    final index = _reports.indexWhere((r) => r.id == reportId);
    if (index == -1) return;
    final current = _reports[index];

    if (saveDraftOnly) {
      _reports[index] = current.copyWith(
        completionPercent: completionPercent,
        accomplishments: accomplishments,
        nextSteps: nextSteps,
        submissionNote: responseNote,
        footerLeftLabel: 'Revision draft saved locally',
        lastUpdatedLabel:
            '${current.revisions.length} revisions • Draft saved just now',
      );
      notifyListeners();
      return;
    }

    final nextVersion = _bumpMajorVersion(current.versionTag);
    final newRevision = ProgressReportRevision(
      id: 'rev_${reportId}_${current.revisions.length + 1}',
      versionTag: nextVersion,
      authorName: current.authorName,
      authorInitials: current.authorInitials,
      authorRole: current.authorRole,
      timestampLabel: 'Just now',
      actionLabel: 'Resubmitted',
      comment: responseNote,
      completionPercent: completionPercent,
      previousPercent: current.completionPercent,
      status: ProgressReportStatus.submitted,
    );

    _reports[index] = current.copyWith(
      status: ProgressReportStatus.submitted,
      versionTag: nextVersion,
      completionPercent: completionPercent,
      accomplishments: accomplishments,
      nextSteps: nextSteps,
      submissionNote: responseNote,
      flaggedSections: const [],
      footerLeftLabel: current.authorName,
      footerRightLabel: 'Pending Admin Review',
      lastUpdatedLabel:
          '${current.revisions.length + 1} revisions • Resubmitted just now',
      revisions: [newRevision, ...current.revisions],
    );
    _selectedReportId = reportId;
    notifyListeners();
  }
}
