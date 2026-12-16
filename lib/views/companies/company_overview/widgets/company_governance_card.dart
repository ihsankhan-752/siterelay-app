import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

/// Governance & Profile details card on Company Overview.
class CompanyGovernanceCard extends StatelessWidget {
  final CompanyModel company;

  const CompanyGovernanceCard({super.key, required this.company});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'GOVERNANCE & PROFILE',
            style: AppTextStyles.labelSm(color: AppColors.outline)
                .copyWith(letterSpacing: 0.9),
          ),
        ),
        const SizedBox(height: AppSpacing.xs + 2),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Description', style: AppTextStyles.labelSm()),
              const SizedBox(height: 4),
              Text(
                company.description,
                style: AppTextStyles.bodyMd().copyWith(height: 1.5),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                child: Divider(color: AppColors.surfaceContainerLow, height: 1),
              ),
              CompanyMetaInfoRow(
                icon: Icons.contact_mail_outlined,
                iconColor: AppColors.outline,
                label: 'Primary Contact / Billing Owner',
                child: RichText(
                  text: TextSpan(
                    style: AppTextStyles.bodySm(color: AppColors.onSurface),
                    children: [
                      TextSpan(
                        text: '${company.billingOwnerName} ',
                        style: AppTextStyles.labelMd(
                          color: AppColors.onSurface,
                        ),
                      ),
                      TextSpan(
                        text: '(${company.billingOwnerEmail})',
                        style: AppTextStyles.dataMono(
                          fontSize: 11,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm + 2),
              CompanyMetaInfoRow(
                icon: Icons.calendar_today_outlined,
                iconColor: AppColors.outline,
                label: 'Established',
                child: Text(
                  company.establishedDate,
                  style: AppTextStyles.bodySm(color: AppColors.onSurface),
                ),
              ),
              const SizedBox(height: AppSpacing.sm + 2),
              const CompanyMetaInfoRow(
                icon: Icons.verified_user_outlined,
                iconColor: AppColors.tertiary,
                label: 'Security & Compliance',
                child: Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      CompanyComplianceChip(label: 'SSO Enforced'),
                      CompanyComplianceChip(label: 'RBAC Strict'),
                      CompanyComplianceChip(
                        label: 'SOC2 Type II',
                        textColor: AppColors.tertiary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CompanyMetaInfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final Widget child;

  const CompanyMetaInfoRow({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.labelSm()),
              const SizedBox(height: 2),
              child,
            ],
          ),
        ),
      ],
    );
  }
}

class CompanyComplianceChip extends StatelessWidget {
  final String label;
  final Color textColor;

  const CompanyComplianceChip({
    super.key,
    required this.label,
    this.textColor = AppColors.onSurface,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      ),
      child: Text(
        label,
        style: AppTextStyles.dataMono(fontSize: 10, color: textColor),
      ),
    );
  }
}
