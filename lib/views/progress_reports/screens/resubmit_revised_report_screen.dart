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
import '../widgets/progress_report_review_widgets.dart';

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
  bool _initialized = false;

  @override
  void dispose() {
    _accomplishmentsController.dispose();
    _nextStepsController.dispose();
    _responseController.dispose();
    super.dispose();
  }

  List<String> _parseLines(String raw) {
    return raw
        .split('\n')
        .map((line) => line.replaceFirst(RegExp(r'^[•\-\*]\s*'), '').trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  void _initFromReport(ProgressReportModel report) {
    if (_initialized) return;
    _initialized = true;
    _report = report;
    _originalPercent = report.completionPercent;
    _updatedPercent =
        (report.completionPercent + 8).clamp(report.completionPercent, 100);
    _accomplishmentsController.text =
        report.accomplishments.map((e) => '• $e').join('\n');
    _nextStepsController.text =
        report.nextSteps.map((e) => '• $e').join('\n');
    _responseController.text =
        'Added p95 load-test latency benchmarks (48ms -> 31ms) and locked target rollout window.';
  }

  void _saveOrResubmit(ProgressReportModel report, {required bool draftOnly}) {
    if (!draftOnly && !(_formKey.currentState?.validate() ?? false)) return;

    context.read<ProgressReportController>().resubmitRevisedReport(
          reportId: report.id,
          completionPercent: _updatedPercent,
          accomplishments: _parseLines(_accomplishmentsController.text),
          nextSteps: _parseLines(_nextStepsController.text),
          responseNote: _responseController.text.trim(),
          saveDraftOnly: draftOnly,
        );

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

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProgressReportController>();
    final resolved = (widget.reportId != null
            ? controller.getById(widget.reportId!)
            : null) ??
        _report ??
        controller.selectedReport;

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

    _initFromReport(resolved);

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
                      _UpdatedProgressSliderTile(
                        originalPercent: _originalPercent,
                        updatedPercent: _updatedPercent,
                        onChanged: (val) =>
                            setState(() => _updatedPercent = val),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _RevisedTextSection(
                        controller: _accomplishmentsController,
                        label: 'Accomplishments (Updated)',
                        badgeLabel: 'Revised',
                        maxLines: 4,
                        validator: (v) => Validators.requiredField(
                          v,
                          fieldName: 'Accomplishments',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _RevisedTextSection(
                        controller: _nextStepsController,
                        label: 'Next Steps (Updated)',
                        badgeLabel: 'Revised',
                        maxLines: 3,
                        validator: (v) => Validators.requiredField(
                          v,
                          fieldName: 'Next steps',
                        ),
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
                        validator: (v) => Validators.requiredField(
                          v,
                          fieldName: 'Response to reviewer',
                        ),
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
                      onPressed: () =>
                          _saveOrResubmit(resolved, draftOnly: true),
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
                      onPressed: () =>
                          _saveOrResubmit(resolved, draftOnly: false),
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

  String _nextVersionLabel(String versionTag) {
    final cleaned = versionTag.replaceFirst('v', '');
    final major = int.tryParse(cleaned.split('.').first) ?? 1;
    return 'v${major + 1}.0';
  }
}

class _UpdatedProgressSliderTile extends StatelessWidget {
  final int originalPercent;
  final int updatedPercent;
  final ValueChanged<int> onChanged;

  const _UpdatedProgressSliderTile({
    required this.originalPercent,
    required this.updatedPercent,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Updated Progress',
                style: AppTextStyles.labelMd(color: AppColors.onSurface)
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '$updatedPercent%',
                    style: AppTextStyles.dataMono(
                      fontSize: 18,
                      color: AppColors.tertiary,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '(was $originalPercent%)',
                    style: AppTextStyles.labelSm(color: AppColors.outline),
                  ),
                ],
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.tertiary,
              inactiveTrackColor: AppColors.surfaceContainerHighest,
              thumbColor: AppColors.tertiary,
            ),
            child: Slider(
              value: updatedPercent.toDouble(),
              min: 0,
              max: 100,
              divisions: 100,
              onChanged: (v) => onChanged(v.round()),
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: updatedPercent / 100.0,
              minHeight: 8,
              backgroundColor: AppColors.surfaceContainerHighest,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.tertiary),
            ),
          ),
        ],
      ),
    );
  }
}

class _RevisedTextSection extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String badgeLabel;
  final int maxLines;
  final String? Function(String?)? validator;

  const _RevisedTextSection({
    required this.controller,
    required this.label,
    required this.badgeLabel,
    required this.maxLines,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTextStyles.labelMd(color: AppColors.onSurface)
                  .copyWith(fontWeight: FontWeight.w600),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.tertiaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Text(
                badgeLabel,
                style: AppTextStyles.labelSm(color: AppColors.tertiary),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          style: AppTextStyles.bodyMd(),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.surfaceContainer,
            contentPadding: const EdgeInsets.all(AppSpacing.md),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
