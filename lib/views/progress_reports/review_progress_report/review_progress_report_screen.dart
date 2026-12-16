import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/review_condensed_content_card.dart';
import 'widgets/review_header_card.dart';

/// Company Admin review decision screen matching `siterelay_review_progress_report`.
class ReviewProgressReportScreen extends StatefulWidget {
  final String? reportId;

  const ReviewProgressReportScreen({super.key, this.reportId});

  @override
  State<ReviewProgressReportScreen> createState() =>
      _ReviewProgressReportScreenState();
}

class _ReviewProgressReportScreenState
    extends State<ReviewProgressReportScreen> {
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  ProgressReportModel? _resolveReport() {
    if (AppLists.progressReports.isEmpty) return null;
    if (widget.reportId == null) return AppLists.progressReports.first;
    for (final report in AppLists.progressReports) {
      if (report.id == widget.reportId) return report;
    }
    return AppLists.progressReports.first;
  }

  void _approve(ProgressReportModel report) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${report.code} approved for executive summary')),
      );
    Navigator.of(context).pop();
  }

  void _requestRevision(ProgressReportModel report) {
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.requestRevision,
      arguments: report.id,
    );
  }

  Future<void> _confirmReject(ProgressReportModel report) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text('Reject ${report.code}?', style: AppTextStyles.headlineSm()),
        content: Text(
          'Rejecting closes this checkpoint with status Rejected. Use Request Revision if edits are expected.',
          style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLg(color: AppColors.onSurfaceVariant),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              'Reject Report',
              style: AppTextStyles.labelLg(color: AppColors.errorSoft),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${report.code} marked as Rejected')),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final report = _resolveReport();

    if (report == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Review Report', showBackButton: true),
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
              title: 'Review Report',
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
                        color: AppColors.primaryContainer.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: Text(
                        'Company Admin',
                        style: AppTextStyles.labelSm(color: AppColors.primary),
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
                    ReviewHeaderCard(report: report),
                    const SizedBox(height: AppSpacing.lg),
                    if (report.submissionNote != null &&
                        report.submissionNote!.trim().isNotEmpty) ...[
                      ReviewSubmissionNoteQuote(note: report.submissionNote!),
                      const SizedBox(height: AppSpacing.lg),
                    ],
                    ReviewCondensedContentCard(report: report),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Admin Review Comment',
                      style: AppTextStyles.labelMd(color: AppColors.onSurface)
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    TextField(
                      controller: _commentController,
                      maxLines: 3,
                      style: AppTextStyles.bodyMd(),
                      decoration: InputDecoration(
                        hintText:
                            'Add approval notes or feedback for the Project Manager...',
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
                    title: 'Approve Report',
                    leadingIcon: Icons.verified_outlined,
                    backgroundColor: AppColors.tertiaryContainer,
                    foregroundColor: AppColors.onTertiaryContainer,
                    height: AppSpacing.inputHeight,
                    onPressed: () => _approve(report),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 44,
                          child: FilledButton(
                            onPressed: () => _requestRevision(report),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.warning.withValues(
                                alpha: 0.16,
                              ),
                              foregroundColor: AppColors.warning,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusXl,
                                ),
                              ),
                            ),
                            child: Text(
                              'Request Revision',
                              style: AppTextStyles.labelMd(
                                color: AppColors.warning,
                              ).copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: SizedBox(
                          height: 44,
                          child: FilledButton(
                            onPressed: () => _confirmReject(report),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.errorContainer
                                  .withValues(alpha: 0.6),
                              foregroundColor: AppColors.errorSoft,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusXl,
                                ),
                              ),
                            ),
                            child: Text(
                              'Reject Report',
                              style: AppTextStyles.labelMd(
                                color: AppColors.errorSoft,
                              ).copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    ],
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
