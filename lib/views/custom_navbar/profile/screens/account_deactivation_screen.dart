import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/profile_secondary_widgets.dart';

class AccountDeactivationScreen extends StatefulWidget {
  const AccountDeactivationScreen({super.key});

  @override
  State<AccountDeactivationScreen> createState() =>
      _AccountDeactivationScreenState();
}

class _AccountDeactivationScreenState extends State<AccountDeactivationScreen> {
  final TextEditingController _verifyController = TextEditingController();
  bool _acknowledged = false;

  @override
  void initState() {
    super.initState();
    _verifyController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _verifyController.dispose();
    super.dispose();
  }

  bool get _isPhraseMatched =>
      _verifyController.text.trim().toUpperCase() == 'DEACTIVATE';

  @override
  Widget build(BuildContext context) {
    final isReadyPreview = _acknowledged && _isPhraseMatched;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Account Deactivation Confirmation',
              showBackButton: true,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  const _DeactivationPreviewBanner(),
                  const SizedBox(height: AppSpacing.xl),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: AppColors.errorContainer.withValues(
                                  alpha: 0.3,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusLg,
                                ),
                              ),
                              child: const Icon(
                                Icons.warning,
                                size: 24,
                                color: AppColors.errorSoft,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CRITICAL ACTION',
                                    style: AppTextStyles.labelSm(
                                      color: AppColors.errorSoft,
                                    ),
                                  ),
                                  Text(
                                    'Irreversible Deactivation',
                                    style: AppTextStyles.headlineSm(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Deactivating your SiteRelay engineer identity disconnects continuous telemetry monitoring and revokes access across shared topologies.',
                          style: AppTextStyles.bodyMd(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        const DeactivationConsequenceTile(
                          icon: Icons.domain_disabled_outlined,
                          title: 'Organization & Project Access',
                          description:
                              'Immediate loss of cluster telemetry, runbooks, and alerting channels.',
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        const DeactivationConsequenceTile(
                          icon: Icons.assignment_late_outlined,
                          title: 'Active Incident Reassignment',
                          description:
                              'All ongoing on-call schedules and tasks convert to unassigned state.',
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        const DeactivationConsequenceTile(
                          icon: Icons.key_off_outlined,
                          title: 'API & CLI Telemetry Revocation',
                          description:
                              'Personal API keys, daemon listeners, and local tokens expire instantly.',
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        const DeactivationConsequenceTile(
                          icon: Icons.history_toggle_off,
                          iconColor: AppColors.outline,
                          title: '30-Day SOC2 Compliance Hold',
                          description:
                              'Audit trails are archived for 30 calendar days before permanent hard scrub.',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () =>
                              setState(() => _acknowledged = !_acknowledged),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Checkbox(
                                value: _acknowledged,
                                onChanged: (val) => setState(
                                  () => _acknowledged = val ?? false,
                                ),
                                activeColor: AppColors.primaryContainer,
                                checkColor: AppColors.onPrimaryContainer,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Text(
                                    'I understand the operational consequences of deactivating my account.',
                                    style: AppTextStyles.bodyMd(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RichText(
                              text: TextSpan(
                                text: 'Type ',
                                style: AppTextStyles.labelMd(
                                  color: AppColors.onSurfaceVariant,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'DEACTIVATE',
                                    style: AppTextStyles.dataMono(
                                      fontSize: 13,
                                      color: AppColors.errorSoft,
                                    ).copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const TextSpan(text: ' to verify'),
                                ],
                              ),
                            ),
                            Text(
                              _isPhraseMatched
                                  ? 'MATCHED'
                                  : _verifyController.text.isNotEmpty
                                  ? 'MISMATCH'
                                  : 'PENDING',
                              style: AppTextStyles.labelSm(
                                color: _isPhraseMatched
                                    ? AppColors.tertiary
                                    : AppColors.outline,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        TextField(
                          controller: _verifyController,
                          textCapitalization: TextCapitalization.characters,
                          style: AppTextStyles.dataMono(
                            fontSize: 13,
                            color: AppColors.onSurface,
                          ),
                          decoration: InputDecoration(
                            hintText: 'DEACTIVATE',
                            hintStyle: AppTextStyles.dataMono(
                              fontSize: 13,
                              color: AppColors.outlineVariant,
                            ),
                            filled: true,
                            fillColor: AppColors.surfaceContainerLow,
                            suffixIcon: Icon(
                              _isPhraseMatched
                                  ? Icons.check_circle
                                  : Icons.lock_outline,
                              size: 20,
                              color: _isPhraseMatched
                                  ? AppColors.tertiary
                                  : AppColors.outlineVariant,
                            ),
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
                  const SizedBox(height: AppSpacing.xl),
                  Material(
                    color: isReadyPreview
                        ? AppColors.errorContainer.withValues(alpha: 0.45)
                        : AppColors.errorContainer.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      onTap: () {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Restricted: Concept Only (v2.6) — Transfer on-call shifts first.',
                              ),
                            ),
                          );
                      },
                      child: SizedBox(
                        height: 48,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.person_off_outlined,
                                size: 20,
                                color: isReadyPreview
                                    ? AppColors.errorSoft
                                    : AppColors.errorSoft.withValues(
                                        alpha: 0.45,
                                      ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Deactivate Account',
                                style: AppTextStyles.labelLg(
                                  color: isReadyPreview
                                      ? AppColors.errorSoft
                                      : AppColors.errorSoft.withValues(
                                          alpha: 0.45,
                                        ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusFull,
                                  ),
                                ),
                                child: Text(
                                  'LOCKED',
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back, size: 19),
                      label: Text(
                        'Cancel & Return to Settings',
                        style: AppTextStyles.labelLg(),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.surfaceContainer,
                        foregroundColor: AppColors.onSurface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusXl,
                          ),
                        ),
                      ),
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

class _DeactivationPreviewBanner extends StatelessWidget {
  const _DeactivationPreviewBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TelemetryStatusPill(
            label: 'Concept Preview • Planned for v2.6',
            dotColor: AppColors.primary,
            textColor: AppColors.onSecondaryContainer,
            backgroundColor: AppColors.secondaryContainer,
            useMonospace: false,
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.science_outlined,
                  size: 20,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'Account deactivation workflow is currently under governance review and not yet available for direct execution.',
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
