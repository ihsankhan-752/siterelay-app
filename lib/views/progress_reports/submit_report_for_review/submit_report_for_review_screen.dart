import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/submit_report_cards.dart';

/// Submit Report for Review screen matching `siterelay_submit_report_for_review`.
class SubmitReportForReviewScreen extends StatefulWidget {
  final String? reportId;

  const SubmitReportForReviewScreen({super.key, this.reportId});

  @override
  State<SubmitReportForReviewScreen> createState() =>
      _SubmitReportForReviewScreenState();
}

class _SubmitReportForReviewScreenState
    extends State<SubmitReportForReviewScreen> {
  final TextEditingController _noteController = TextEditingController();
  bool _isSubmitting = false;
  ProgressReportModel? _report;

  @override
  void initState() {
    super.initState();
    _report = _resolveReport();
    if (_report != null) {
      _noteController.text =
          _report!.submissionNote ??
          'Ready for sign-off. All sprint milestone metrics and blockers are documented.';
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
    _noteController.dispose();
    super.dispose();
  }

  void _keepAsDraft() => Navigator.of(context).pop();

  Future<void> _confirmAndSubmit(ProgressReportModel report) async {
    setState(() => _isSubmitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 220));
    if (!mounted) return;

    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${report.code} submitted to ${report.reviewerName} for review',
          ),
        ),
      );
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.progressReportDetails,
      arguments: report.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final report = _report;

    if (report == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Submit for Review', showBackButton: true),
              Expanded(child: Center(child: Text('Progress report unavailable'))),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Submit for Review',
              showBackButton: true,
              trailingActions: [
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: Center(
                    child: Text(
                      report.code,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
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
                    SubmitTransitionBanner(report: report),
                    const SizedBox(height: AppSpacing.lg),
                    SubmitChecklistCard(report: report),
                    const SizedBox(height: AppSpacing.lg),
                    SubmitReviewerCard(report: report),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Note to Reviewer (Optional)',
                      style: AppTextStyles.labelMd(color: AppColors.onSurface)
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    TextField(
                      controller: _noteController,
                      maxLines: 3,
                      style: AppTextStyles.bodyMd(),
                      decoration: InputDecoration(
                        hintText: 'Add context for the Company Admin...',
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PrimaryButton(
                    title: 'Confirm & Submit Report',
                    leadingIcon: Icons.send_outlined,
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.onPrimaryContainer,
                    isLoading: _isSubmitting,
                    onPressed: () => _confirmAndSubmit(report),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  SecondaryButton(
                    title: 'Keep as Draft',
                    height: 44,
                    backgroundColor: AppColors.surfaceContainer,
                    foregroundColor: AppColors.onSurfaceVariant,
                    onPressed: _keepAsDraft,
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
