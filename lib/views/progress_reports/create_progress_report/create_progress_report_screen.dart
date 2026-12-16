import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../models/progress_report_model.dart';
import '../../../models/project_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/progress_report_status_badge.dart';
import 'widgets/labeled_period_button.dart';
import 'widgets/read_only_report_id_tile.dart';
import 'widgets/report_form_widgets.dart';
import 'widgets/report_period_picker_sheet.dart';
import 'widgets/report_project_picker_sheet.dart';

/// Arguments supporting both new report creation and editing an existing draft.
class CreateProgressReportArgs {
  final String? initialProjectId;
  final String? draftReportId;

  const CreateProgressReportArgs({
    this.initialProjectId,
    this.draftReportId,
  });
}

/// Create Progress Report screen matching `siterelay_create_progress_report`.
class CreateProgressReportScreen extends StatefulWidget {
  final String? initialProjectId;
  final String? draftReportId;

  const CreateProgressReportScreen({
    super.key,
    this.initialProjectId,
    this.draftReportId,
  });

  @override
  State<CreateProgressReportScreen> createState() =>
      _CreateProgressReportScreenState();
}

class _CreateProgressReportScreenState
    extends State<CreateProgressReportScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _accomplishmentsController = TextEditingController();
  final _challengesController = TextEditingController();
  final _nextStepsController = TextEditingController();

  String? _selectedProjectId;
  String _selectedPeriod = 'Oct 28 – Nov 03';
  int _completionPercent = 78;
  ProgressReportModel? _editingDraft;

  @override
  void initState() {
    super.initState();
    _editingDraft = _findDraftById(widget.draftReportId);

    if (_editingDraft != null) {
      final draft = _editingDraft!;
      _selectedProjectId = draft.projectId;
      _selectedPeriod = draft.periodLabel;
      _completionPercent = draft.completionPercent;
      _titleController.text = draft.title;
      _accomplishmentsController.text =
          draft.accomplishments.map((e) => '• $e').join('\n');
      _challengesController.text = draft.challengesNote;
      _nextStepsController.text =
          draft.nextSteps.map((e) => '• $e').join('\n');
    } else {
      _selectedProjectId =
          widget.initialProjectId ??
          (AppLists.projects.isNotEmpty ? AppLists.projects.first.id : null);
      _selectedPeriod = 'Oct 21 – Oct 27';
      _titleController.text = 'Sprint 34 Weekly Delivery Report';
      _accomplishmentsController.text =
          '• Completed OAuth2 PKCE token rotation & GraphQL retry interceptor.\n'
          '• Finalized iOS & Android push notification payload routing.\n'
          '• Reduced cold-start telemetry latency by 18%.';
      _challengesController.text =
          '• Staging Redis cluster failover delayed automated integration tests by 1 day.';
      _nextStepsController.text =
          '• Complete QA regression suite on staging build v2.0.4.\n'
          '• Prepare App Store Connect release notes and rollout flags.';
    }
  }

  ProgressReportModel? _findDraftById(String? id) {
    if (id == null) return null;
    for (final report in AppLists.progressReports) {
      if (report.id == id) return report;
    }
    return null;
  }

  ProjectModel? _resolveProject() {
    if (AppLists.projects.isEmpty) return null;
    if (_selectedProjectId != null) {
      for (final project in AppLists.projects) {
        if (project.id == _selectedProjectId) return project;
      }
    }
    return AppLists.projects.first;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _accomplishmentsController.dispose();
    _challengesController.dispose();
    _nextStepsController.dispose();
    super.dispose();
  }

  void _openProjectPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => ReportProjectPickerSheet(
        projects: AppLists.projects,
        selectedProjectId: _selectedProjectId,
        onSelect: (projectId) {
          setState(() => _selectedProjectId = projectId);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  void _openPeriodPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => ReportPeriodPickerSheet(
        periods: AppLists.reportPeriodOptions,
        selectedPeriod: _selectedPeriod,
        onSelect: (period) {
          setState(() => _selectedPeriod = period);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  void _onCompletionChanged(int value) {
    setState(() => _completionPercent = value);
  }

  String? _validateTitle(String? value) =>
      Validators.requiredField(value, fieldName: 'Report title');

  String? _validateAccomplishments(String? value) =>
      Validators.requiredField(value, fieldName: 'Accomplishments');

  String? _validateNextSteps(String? value) =>
      Validators.requiredField(value, fieldName: 'Next steps');

  void _saveAsDraft(String displayCode) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$displayCode saved as draft')),
      );
    Navigator.of(context).pop();
  }

  void _proceedToSubmitReview() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final targetId =
        _editingDraft?.id ??
        (AppLists.progressReports.isNotEmpty
            ? AppLists.progressReports.first.id
            : null);

    Navigator.of(context).pushReplacementNamed(
      AppRoutes.submitReportForReview,
      arguments: targetId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final companyName = AppLists.companies.isNotEmpty
        ? AppLists.companies.first.name
        : 'Acme Corporation';
    final selectedProject = _resolveProject();
    final displayCode = _editingDraft?.code ?? 'PR-2024-W45';

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Create Progress Report',
              showBackButton: true,
              trailingActions: [
                Padding(
                  padding: EdgeInsets.only(right: AppSpacing.xs),
                  child: Center(
                    child: ProgressReportStatusBadge(
                      status: ProgressReportStatus.draft,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    AppSpacing.sm,
                    AppSpacing.screenMargin,
                    AppSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (selectedProject != null) ...[
                        ReportProjectSelectorTile(
                          project: selectedProject,
                          companyName: companyName,
                          onTap: _openProjectPicker,
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                      Row(
                        children: [
                          Expanded(
                            child: LabeledPeriodButton(
                              period: _selectedPeriod,
                              onTap: _openPeriodPicker,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: ReadOnlyReportIdTile(code: displayCode),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppTextField(
                        label: 'Report Title *',
                        hintText: 'Enter weekly delivery or milestone title',
                        controller: _titleController,
                        validator: _validateTitle,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ReportCompletionSliderCard(
                        completionPercent: _completionPercent,
                        onChanged: _onCompletionChanged,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ReportSectionTextArea(
                        controller: _accomplishmentsController,
                        label: 'Accomplishments',
                        icon: Icons.check_circle_outline,
                        iconColor: AppColors.tertiary,
                        trailingHint: 'Key milestones',
                        hintText:
                            'List completed work items, releases, and metrics...',
                        isRequired: true,
                        maxLines: 4,
                        validator: _validateAccomplishments,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ReportSectionTextArea(
                        controller: _challengesController,
                        label: 'Challenges & Blockers',
                        icon: Icons.warning_amber_rounded,
                        iconColor: AppColors.warning,
                        trailingHint: 'Risks or delays',
                        hintText:
                            'Document dependencies, regressions, or timeline risks...',
                        maxLines: 3,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ReportSectionTextArea(
                        controller: _nextStepsController,
                        label: 'Next Steps',
                        icon: Icons.arrow_forward,
                        iconColor: AppColors.primary,
                        trailingHint: 'Upcoming sprint',
                        hintText:
                            'Outline upcoming milestones and release targets...',
                        isRequired: true,
                        maxLines: 3,
                        validator: _validateNextSteps,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.md,
                AppSpacing.screenMargin,
                AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.94),
                border: Border(
                  top: BorderSide(
                    color: AppColors.outlineVariant.withValues(alpha: 0.3),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      title: 'Save as Draft',
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.onSurface,
                      onPressed: () => _saveAsDraft(displayCode),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: PrimaryButton(
                      title: 'Submit for Review',
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      onPressed: _proceedToSubmitReview,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
