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
import '../../custom_navbar/projects/widgets/project_form_fields.dart';
import 'widgets/deadline_selector_tile.dart';
import 'widgets/revision_selection_widgets.dart';
import 'widgets/revision_target_banner.dart';

class RequestRevisionScreen extends StatefulWidget {
  final String? reportId;

  const RequestRevisionScreen({super.key, this.reportId});

  @override
  State<RequestRevisionScreen> createState() => _RequestRevisionScreenState();
}

class _RequestRevisionScreenState extends State<RequestRevisionScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _feedbackController = TextEditingController(
    text:
        'Please add p95 latency benchmark numbers for the gateway migration and clarify the target cutover date in Next Steps before final sign-off.',
  );

  final Set<String> _flaggedSections = {'Accomplishments', 'Next Steps'};
  String _selectedReason = 'Missing Metrics';
  String _deadlineLabel = 'Oct 24, 2024 • 5:00 PM';

  @override
  void dispose() {
    _feedbackController.dispose();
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

  void _toggleSection(String section) {
    setState(() {
      if (_flaggedSections.contains(section)) {
        _flaggedSections.remove(section);
      } else {
        _flaggedSections.add(section);
      }
    });
  }

  void _selectReason(String tag) {
    setState(() => _selectedReason = tag);
  }

  String? _validateFeedback(String? value) =>
      Validators.requiredField(value, fieldName: 'Reviewer feedback');

  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 2)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _deadlineLabel = '${formatProjectDate(picked)} • 5:00 PM';
    });
  }

  void _cancel() => Navigator.of(context).pop();

  void _sendRequest(ProgressReportModel report) {
    if (_flaggedSections.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Select at least one section to flag for revision'),
          ),
        );
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Revision request sent for ${report.code}')),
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
              AppTopBar(title: 'Request Revision', showBackButton: true),
              Expanded(
                child: Center(child: Text('Progress report unavailable')),
              ),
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
              title: 'Request Revision',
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
                        'Revision',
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
                      RevisionTargetBanner(report: report),
                      const SizedBox(height: AppSpacing.lg),
                      RichText(
                        text: TextSpan(
                          text: 'Flagged Sections ',
                          style: AppTextStyles.labelMd(
                            color: AppColors.onSurface,
                          ).copyWith(fontWeight: FontWeight.w600),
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
                      RevisionFlaggedSectionGrid(
                        allSections: AppLists.revisionFlaggedSections,
                        selectedSections: _flaggedSections,
                        onToggleSection: _toggleSection,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Revision Reason',
                        style: AppTextStyles.labelMd(
                          color: AppColors.onSurface,
                        ).copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      RevisionReasonChipRow(
                        reasons: AppLists.revisionReasonTags,
                        selectedReason: _selectedReason,
                        onSelected: _selectReason,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      RichText(
                        text: TextSpan(
                          text: 'Reviewer Feedback ',
                          style: AppTextStyles.labelMd(
                            color: AppColors.onSurface,
                          ).copyWith(fontWeight: FontWeight.w600),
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
                        controller: _feedbackController,
                        maxLines: 4,
                        validator: _validateFeedback,
                        style: AppTextStyles.bodyMd(),
                        decoration: InputDecoration(
                          hintText:
                              'Specify what metrics, blockers, or milestones need revision...',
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
                      const SizedBox(height: AppSpacing.lg),
                      DeadlineSelectorTile(
                        deadlineLabel: _deadlineLabel,
                        onTap: _pickDeadline,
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
                      title: 'Cancel',
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.onSurface,
                      onPressed: _cancel,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(
                      title: 'Send Revision Request',
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.warning,
                      foregroundColor: AppColors.surface,
                      onPressed: () => _sendRequest(report),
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
