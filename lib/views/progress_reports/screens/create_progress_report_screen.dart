import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/progress_report_controller.dart';
import '../../../controllers/project_controller.dart';
import '../../../models/progress_report_model.dart';
import '../../../models/project_model.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/progress_report_form_widgets.dart';
import '../widgets/progress_report_status_badge.dart';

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
  bool _initialized = false;

  static const _periodOptions = [
    'Oct 21 – Oct 27',
    'Oct 28 – Nov 03',
    'Nov 04 – Nov 10',
    'Nov 11 – Nov 17',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    final reportCtrl = context.read<ProgressReportController>();
    final projectCtrl = context.read<ProjectController>();

    if (widget.draftReportId != null) {
      _editingDraft = reportCtrl.getById(widget.draftReportId!);
    }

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
      _selectedProjectId = widget.initialProjectId ??
          projectCtrl.selectedProject?.id ??
          (projectCtrl.projects.isNotEmpty
              ? projectCtrl.projects.first.id
              : null);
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

  @override
  void dispose() {
    _titleController.dispose();
    _accomplishmentsController.dispose();
    _challengesController.dispose();
    _nextStepsController.dispose();
    super.dispose();
  }

  List<String> _parseBulletLines(String raw) {
    return raw
        .split('\n')
        .map((line) => line.replaceFirst(RegExp(r'^[•\-\*]\s*'), '').trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  void _openProjectPicker(
    BuildContext context,
    ProjectController projectCtrl,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => _ReportProjectPickerSheet(
        projects: projectCtrl.projects,
        selectedProjectId: _selectedProjectId,
        onSelect: (projectId) {
          setState(() => _selectedProjectId = projectId);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  void _openPeriodPicker(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => _ReportPeriodPickerSheet(
        periods: _periodOptions,
        selectedPeriod: _selectedPeriod,
        onSelect: (period) {
          setState(() => _selectedPeriod = period);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  ProgressReportModel? _persistReport(
    ProjectModel? project,
    String companyName,
  ) {
    if (!(_formKey.currentState?.validate() ?? false)) return null;
    if (project == null) return null;

    final ctrl = context.read<ProgressReportController>();
    final accomplishments = _parseBulletLines(_accomplishmentsController.text);
    final nextSteps = _parseBulletLines(_nextStepsController.text);
    final challenges =
        _challengesController.text.replaceFirst(RegExp(r'^[•\-\*]\s*'), '').trim();

    if (_editingDraft != null) {
      ctrl.updateDraft(
        reportId: _editingDraft!.id,
        projectId: project.id,
        projectName: project.name,
        companyName: companyName,
        sprintLabel: project.sprintLabel,
        periodLabel: _selectedPeriod,
        title: _titleController.text.trim(),
        completionPercent: _completionPercent,
        accomplishments: accomplishments,
        challengesNote: challenges,
        nextSteps: nextSteps,
      );
      return ctrl.getById(_editingDraft!.id);
    }

    final created = ctrl.createReport(
      projectId: project.id,
      projectName: project.name,
      companyName: companyName,
      sprintLabel: project.sprintLabel,
      periodLabel: _selectedPeriod,
      title: _titleController.text.trim(),
      completionPercent: _completionPercent,
      accomplishments: accomplishments,
      challengesNote: challenges,
      nextSteps: nextSteps,
      saveAsDraft: true,
    );
    _editingDraft = created;
    return created;
  }

  void _saveAsDraft(ProjectModel? project, String companyName) {
    final saved = _persistReport(project, companyName);
    if (saved == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${saved.code} saved as draft')),
      );
    Navigator.of(context).pop();
  }

  void _proceedToSubmitReview(ProjectModel? project, String companyName) {
    final saved = _persistReport(project, companyName);
    if (saved == null) return;

    Navigator.of(context).pushReplacementNamed(
      AppRoutes.submitReportForReview,
      arguments: saved.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final projectCtrl = context.watch<ProjectController>();
    final reportCtrl = context.watch<ProgressReportController>();
    final companyName = context.select<CompanyController, String>(
      (c) => c.activeCompany.name,
    );

    final selectedProject =
        (_selectedProjectId != null
            ? projectCtrl.getById(_selectedProjectId!)
            : null) ??
        projectCtrl.selectedProject;
    final displayCode =
        _editingDraft?.code ?? reportCtrl.generateNextReportCode();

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
                          onTap: () => _openProjectPicker(context, projectCtrl),
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                      Row(
                        children: [
                          Expanded(
                            child: _LabeledPeriodButton(
                              period: _selectedPeriod,
                              onTap: () => _openPeriodPicker(context),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: _ReadOnlyReportIdTile(code: displayCode),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppTextField(
                        label: 'Report Title *',
                        hintText: 'Enter weekly delivery or milestone title',
                        controller: _titleController,
                        validator: (v) => Validators.requiredField(
                          v,
                          fieldName: 'Report title',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ReportCompletionSliderCard(
                        completionPercent: _completionPercent,
                        onChanged: (val) =>
                            setState(() => _completionPercent = val),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ReportSectionTextArea(
                        controller: _accomplishmentsController,
                        label: 'Accomplishments',
                        icon: Icons.check_circle_outline,
                        iconColor: AppColors.tertiary,
                        trailingHint: 'Key milestones',
                        hintText: 'List completed work items, releases, and metrics...',
                        isRequired: true,
                        maxLines: 4,
                        validator: (v) => Validators.requiredField(
                          v,
                          fieldName: 'Accomplishments',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ReportSectionTextArea(
                        controller: _challengesController,
                        label: 'Challenges & Blockers',
                        icon: Icons.warning_amber_rounded,
                        iconColor: AppColors.warning,
                        trailingHint: 'Risks or delays',
                        hintText: 'Document dependencies, regressions, or timeline risks...',
                        maxLines: 3,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ReportSectionTextArea(
                        controller: _nextStepsController,
                        label: 'Next Steps',
                        icon: Icons.arrow_forward,
                        iconColor: AppColors.primary,
                        trailingHint: 'Upcoming sprint',
                        hintText: 'Outline upcoming milestones and release targets...',
                        isRequired: true,
                        maxLines: 3,
                        validator: (v) => Validators.requiredField(
                          v,
                          fieldName: 'Next steps',
                        ),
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
                      onPressed: () =>
                          _saveAsDraft(selectedProject, companyName),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: PrimaryButton(
                      title: 'Submit for Review',
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      onPressed: () =>
                          _proceedToSubmitReview(selectedProject, companyName),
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

class _LabeledPeriodButton extends StatelessWidget {
  final String period;
  final VoidCallback onTap;

  const _LabeledPeriodButton({required this.period, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Reporting Period',
          style: AppTextStyles.labelMd(color: AppColors.onSurface).copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Material(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onTap,
            child: Container(
              height: AppSpacing.inputHeight,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      period,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm(color: AppColors.onSurface),
                    ),
                  ),
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 16,
                    color: AppColors.outline,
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

class _ReadOnlyReportIdTile extends StatelessWidget {
  final String code;

  const _ReadOnlyReportIdTile({required this.code});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Report ID',
          style: AppTextStyles.labelMd(color: AppColors.onSurface).copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          height: AppSpacing.inputHeight,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Text(
            code,
            style: AppTextStyles.dataMono(
              fontSize: 13,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _ReportProjectPickerSheet extends StatelessWidget {
  final List<ProjectModel> projects;
  final String? selectedProjectId;
  final ValueChanged<String> onSelect;

  const _ReportProjectPickerSheet({
    required this.projects,
    required this.selectedProjectId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Project', style: AppTextStyles.headlineSm()),
            const SizedBox(height: AppSpacing.md),
            ...projects.map(
              (project) => ListTile(
                leading: const Icon(
                  Icons.folder_outlined,
                  color: AppColors.primary,
                ),
                title: Text(project.name, style: AppTextStyles.labelLg()),
                subtitle: Text(
                  project.sprintLabel,
                  style: AppTextStyles.bodySm(color: AppColors.outline),
                ),
                trailing: project.id == selectedProjectId
                    ? const Icon(Icons.check_circle, color: AppColors.tertiary)
                    : null,
                onTap: () => onSelect(project.id),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportPeriodPickerSheet extends StatelessWidget {
  final List<String> periods;
  final String selectedPeriod;
  final ValueChanged<String> onSelect;

  const _ReportPeriodPickerSheet({
    required this.periods,
    required this.selectedPeriod,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Reporting Period', style: AppTextStyles.headlineSm()),
            const SizedBox(height: AppSpacing.md),
            ...periods.map(
              (period) => ListTile(
                leading: const Icon(
                  Icons.date_range_outlined,
                  color: AppColors.primary,
                ),
                title: Text(period, style: AppTextStyles.labelLg()),
                trailing: period == selectedPeriod
                    ? const Icon(Icons.check_circle, color: AppColors.tertiary)
                    : null,
                onTap: () => onSelect(period),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
