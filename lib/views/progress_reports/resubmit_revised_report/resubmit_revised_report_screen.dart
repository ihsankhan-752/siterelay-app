import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/reviewer_feedback_banner_card.dart';
import 'widgets/revised_text_section.dart';
import 'widgets/updated_progress_slider_tile.dart';

/// Resubmit Revised Report screen matching `siterelay_resubmit_revised_report`.
class ResubmitRevisedReportScreen extends StatefulWidget {
  final String? reportId;

  const ResubmitRevisedReportScreen({super.key, this.reportId});

  @override
  State<ResubmitRevisedReportScreen> createState() =>
      _ResubmitRevisedReportScreenState();
}

class _ResubmitRevisedReportScreenState
    extends State<ResubmitRevisedReportScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _accomplishmentsController =
      TextEditingController();
  final TextEditingController _nextStepsController = TextEditingController();
  final TextEditingController _responseController = TextEditingController();

  ProgressReportModel? _report;
  late int _originalPercent;
  late int _updatedPercent;

  @override
  void initState() {
    super.initState();
    _report = _resolveReport();
    if (_report != null) {
      final report = _report!;
      _originalPercent = report.completionPercent;
      _updatedPercent = (report.completionPercent + 8).clamp(
        report.completionPercent,
        100,
      );
      _accomplishmentsController.text =
          report.accomplishments.map((e) => '• $e').join('\n');
      _nextStepsController.text =
          report.nextSteps.map((e) => '• $e').join('\n');
      _responseController.text =
          'Added p95 load-test latency benchmarks (48ms -> 31ms) and locked target rollout window.';
    } else {
      _originalPercent = 0;
      _updatedPercent = 0;
    }
  }

  ProgressReportModel? _resolveReport() {
    if (AppLists.progressReports.isEmpty) return null;
    if (widget.reportId == null) return AppLists.progressReports.first;
    for (final report in AppLists.progressReports) {
      if (report.id == widget.reportId) return report;
    }
    return AppLists.progressReports.first;
  }

  @override
  void dispose() {
    _accomplishmentsController.dispose();
    _nextStepsController.dispose();
    _responseController.dispose();
    super.dispose();
  }

  void _onProgressChanged(int value) {
    setState(() => _updatedPercent = value);
  }

  String? _validateAccomplishments(String? value) =>
      Validators.requiredField(value, fieldName: 'Accomplishments');

  String? _validateNextSteps(String? value) =>
      Validators.requiredField(value, fieldName: 'Next steps');

  String? _validateResponse(String? value) =>
      Validators.requiredField(value, fieldName: 'Response to reviewer');

  void _saveDraft(ProgressReportModel report) {
    _saveOrResubmit(report, draftOnly: true);
  }

  void _resubmitReport(ProgressReportModel report) {
    _saveOrResubmit(report, draftOnly: false);
  }

  void _saveOrResubmit(ProgressReportModel report, {required bool draftOnly}) {
    if (!draftOnly && !(_formKey.currentState?.validate() ?? false)) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            draftOnly
                ? '${report.code} revision draft saved'
                : '${report.code} resubmitted to ${report.reviewerName}',
          ),
        ),
      );
    Navigator.of(context).pop();
  }

  String _nextVersionLabel(String versionTag) {
    final cleaned = versionTag.replaceFirst('v', '');
    final major = int.tryParse(cleaned.split('.').first) ?? 1;
    return 'v${major + 1}.0';
  }

  @override
  Widget build(BuildContext context) {
    final resolved = _report;

    if (resolved == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Resubmit Report', showBackButton: true),
              Expanded(child: Center(child: Text('Progress report unavailable'))),
            ],
          ),
        ),
      );
    }

    final nextMajor = _nextVersionLabel(resolved.versionTag);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Resubmit Report',
              showBackButton: true,
              trailingActions: [
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: Text(
                        '${resolved.versionTag} -> $nextMajor',
                        style: AppTextStyles.labelSm(color: AppColors.warning),
                      ),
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
                      ReviewerFeedbackBannerCard(report: resolved),
                      const SizedBox(height: AppSpacing.lg),
                      UpdatedProgressSliderTile(
                        originalPercent: _originalPercent,
                        updatedPercent: _updatedPercent,
                        onChanged: _onProgressChanged,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      RevisedTextSection(
                        controller: _accomplishmentsController,
                        label: 'Accomplishments (Updated)',
                        badgeLabel: 'Revised',
                        maxLines: 4,
                        validator: _validateAccomplishments,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      RevisedTextSection(
                        controller: _nextStepsController,
                        label: 'Next Steps (Updated)',
                        badgeLabel: 'Revised',
                        maxLines: 3,
                        validator: _validateNextSteps,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      RichText(
                        text: TextSpan(
                          text: 'Response to Reviewer ',
                          style: AppTextStyles.labelMd(color: AppColors.onSurface)
                              .copyWith(fontWeight: FontWeight.w600),
                          children: [
                            TextSpan(
                              text: '*',
                              style: AppTextStyles.labelMd(
                                color: AppColors.errorSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      TextFormField(
                        controller: _responseController,
                        maxLines: 2,
                        validator: _validateResponse,
                        style: AppTextStyles.bodyMd(),
                        decoration: InputDecoration(
                          hintText:
                              'Summarize what was addressed for the reviewer...',
                          hintStyle: AppTextStyles.bodyMd(
                            color: AppColors.outline,
                          ),
                          filled: true,
                          fillColor: AppColors.surfaceContainer,
                          contentPadding: const EdgeInsets.all(AppSpacing.md),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusXl,
                            ),
                            borderSide: BorderSide.none,
                          ),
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
                      title: 'Save Draft',
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.onSurface,
                      onPressed: () => _saveDraft(resolved),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(
                      title: 'Resubmit Revised Report',
                      leadingIcon: Icons.publish_outlined,
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      onPressed: () => _resubmitReport(resolved),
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
