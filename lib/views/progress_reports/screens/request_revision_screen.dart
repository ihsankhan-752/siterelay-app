import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/progress_report_controller.dart';
import '../../../models/progress_report_model.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../custom_navbar/projects/widgets/project_form_fields.dart';
import '../widgets/progress_report_review_widgets.dart';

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

  static const _allSections = [
    'Accomplishments',
    'Progress %',
    'Challenges',
    'Next Steps',
  ];

  static const _reasonTags = [
    'Missing Metrics',
    'Unclear Blockers',
    'Schedule Update Needed',
  ];

  final Set<String> _flaggedSections = {'Accomplishments', 'Next Steps'};
  String _selectedReason = 'Missing Metrics';
  String _deadlineLabel = 'Oct 24, 2024 • 5:00 PM';

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 2)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked == null) return;
    setState(() {
      _deadlineLabel = '${formatProjectDate(picked)} • 5:00 PM';
    });
  }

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

    context.read<ProgressReportController>().requestRevision(
      reportId: report.id,
      flaggedSections: _flaggedSections.toList(),
      reasonTag: _selectedReason,
      feedback: _feedbackController.text.trim(),
      deadlineLabel: _deadlineLabel,
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Revision request sent for ${report.code}')),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProgressReportController>();
    final report =
        (widget.reportId != null
            ? controller.getById(widget.reportId!)
            : null) ??
        controller.selectedReport;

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
                      _RevisionTargetBanner(report: report),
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
                        allSections: _allSections,
                        selectedSections: _flaggedSections,
                        onToggleSection: (section) {
                          setState(() {
                            if (_flaggedSections.contains(section)) {
                              _flaggedSections.remove(section);
                            } else {
                              _flaggedSections.add(section);
                            }
                          });
                        },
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
                        reasons: _reasonTags,
                        selectedReason: _selectedReason,
                        onSelected: (tag) =>
                            setState(() => _selectedReason = tag),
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
                        validator: (v) => Validators.requiredField(
                          v,
                          fieldName: 'Reviewer feedback',
                        ),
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
                      _DeadlineSelectorTile(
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
                      onPressed: () => Navigator.of(context).pop(),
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

class _RevisionTargetBanner extends StatelessWidget {
  final ProgressReportModel report;

  const _RevisionTargetBanner({required this.report});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${report.code} • ${report.projectName}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.dataMono(
                    fontSize: 11,
                    color: AppColors.outline,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Submitted by ${report.authorName}',
                  style: AppTextStyles.labelLg(),
                ),
              ],
            ),
          ),
          Text(
            '${report.completionPercent}%',
            style: AppTextStyles.dataMono(
              fontSize: 14,
              color: AppColors.warning,
            ).copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _DeadlineSelectorTile extends StatelessWidget {
  final String deadlineLabel;
  final VoidCallback onTap;

  const _DeadlineSelectorTile({
    required this.deadlineLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              const Icon(
                Icons.event_outlined,
                size: 20,
                color: AppColors.warning,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Requested Resubmission By',
                      style: AppTextStyles.labelSm(color: AppColors.outline),
                    ),
                    Text(
                      deadlineLabel,
                      style: AppTextStyles.labelMd(color: AppColors.onSurface),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.edit_outlined,
                size: 18,
                color: AppColors.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
