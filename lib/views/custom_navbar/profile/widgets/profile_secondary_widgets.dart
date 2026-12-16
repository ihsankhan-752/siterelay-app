import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/lists/app_lists.dart';

class PasswordStrengthCard extends StatelessWidget {
  final String password;

  const PasswordStrengthCard({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final hasMinLength = password.length >= 8;
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);
    final hasSpecial = RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]').hasMatch(password);

    final rules = [
      ('Minimum 8 characters', hasMinLength, null),
      ('At least one uppercase letter', hasUppercase, null),
      ('At least one number', hasNumber, null),
      ('At least one special symbol', hasSpecial, '(!@#\$%^&*)'),
    ];

    final passedCount = rules.where((r) => r.$2).length;
    final percent = passedCount * 25;

    final (strengthLabel, strengthColor) = switch (passedCount) {
      4 => ('Strong', AppColors.tertiary),
      3 => ('Good', AppColors.tertiary),
      2 => ('Fair', AppColors.warning),
      _ => ('Weak', AppColors.errorSoft),
    };

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.shield_outlined, size: 18, color: strengthColor),
                  const SizedBox(width: 6),
                  Text(
                    'Password Strength: ',
                    style: AppTextStyles.labelMd(color: AppColors.onSurface),
                  ),
                  Text(
                    strengthLabel,
                    style: AppTextStyles.labelMd(
                      color: strengthColor,
                    ).copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              Text(
                '$percent%',
                style: AppTextStyles.dataMono(
                  fontSize: 13,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: List.generate(4, (index) {
              final active = index < passedCount;
              return Expanded(
                child: Container(
                  height: 6,
                  margin: EdgeInsets.only(right: index < 3 ? 6 : 0),
                  decoration: BoxDecoration(
                    color: active
                        ? strengthColor
                        : AppColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'COMPLEXITY RULES',
            style: AppTextStyles.labelSm(color: AppColors.outline),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...rules.map(
            (rule) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: rule.$2
                          ? AppColors.tertiary.withValues(alpha: 0.2)
                          : AppColors.surfaceContainerHighest,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      rule.$2 ? Icons.check : Icons.radio_button_unchecked,
                      size: rule.$2 ? 13 : 11,
                      color: rule.$2 ? AppColors.tertiary : AppColors.outline,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: RichText(
                      text: TextSpan(
                        text: rule.$1,
                        style: AppTextStyles.bodySm(
                          color: rule.$2
                              ? AppColors.onSurface
                              : AppColors.outline,
                        ),
                        children: [
                          if (rule.$3 != null)
                            TextSpan(
                              text: ' ${rule.$3}',
                              style: AppTextStyles.dataMono(
                                fontSize: 12,
                                color: AppColors.outlineVariant,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Support action card (`Contact Support` / `Report a Problem`) on `HelpSupportScreen`.
class SupportQuickActionCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String title;
  final String subtitle;
  final Widget? statusBadge;
  final Widget footerLeft;
  final String buttonLabel;
  final IconData buttonIcon;
  final bool isPrimaryButton;
  final VoidCallback onPressed;

  const SupportQuickActionCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
    this.statusBadge,
    required this.footerLeft,
    required this.buttonLabel,
    required this.buttonIcon,
    this.isPrimaryButton = false,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Icon(icon, size: 22, color: iconColor),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.headlineSm()),
                    Text(
                      subtitle,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              ?statusBadge,
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              footerLeft,
              FilledButton(
                onPressed: onPressed,
                style: FilledButton.styleFrom(
                  backgroundColor: isPrimaryButton
                      ? AppColors.primaryContainer
                      : AppColors.surfaceContainerHigh,
                  foregroundColor: isPrimaryButton
                      ? AppColors.onPrimaryContainer
                      : AppColors.onSurface,
                  minimumSize: const Size(0, 36),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      buttonLabel,
                      style: AppTextStyles.labelMd(
                        color: isPrimaryButton
                            ? AppColors.onPrimaryContainer
                            : AppColors.onSurface,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 6),
                    Icon(buttonIcon, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Expandable FAQ item matching `siterelay_help_support`.
class SupportFaqAccordionTile extends StatelessWidget {
  final String numberLabel;
  final String question;
  final String answer;
  final bool isExpanded;
  final VoidCallback onToggle;

  const SupportFaqAccordionTile({
    super.key,
    required this.numberLabel,
    required this.question,
    required this.answer,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Text(
                      numberLabel,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: isExpanded
                            ? AppColors.primary
                            : AppColors.outline,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(question, style: AppTextStyles.labelLg()),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 20,
                    color: AppColors.outline,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Text(
                  answer,
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Consequence explanation card inside `AccountDeactivationScreen`.
class DeactivationConsequenceTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;

  const DeactivationConsequenceTile({
    super.key,
    required this.icon,
    this.iconColor = AppColors.errorSoft,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.labelLg()),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void showLogoutConfirmationSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.transparent,
    builder: (sheetContext) => LogoutConfirmationSheet(
      onDismiss: () => Navigator.of(sheetContext).pop(),
    ),
  );
}

/// Logout confirmation modal sheet matching `siterelay_logout_confirmation`.
class LogoutConfirmationSheet extends StatefulWidget {
  final VoidCallback? onDismiss;

  const LogoutConfirmationSheet({super.key, this.onDismiss});

  @override
  State<LogoutConfirmationSheet> createState() =>
      _LogoutConfirmationSheetState();
}

class _LogoutConfirmationSheetState extends State<LogoutConfirmationSheet> {
  bool _isSigningOut = false;

  Future<void> _confirmLogout() async {
    setState(() => _isSigningOut = true);
    await Future<void>.delayed(const Duration(milliseconds: 550));
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final profile = AppLists.userProfile;
    final companyShort = AppLists.companies.isNotEmpty
        ? AppLists.companies.first.shortName
        : 'Acme Corp';

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.md,
        AppSpacing.screenMargin,
        AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Logout Confirmation', style: AppTextStyles.headlineSm()),
              IconButton(
                onPressed:
                    widget.onDismiss ?? () => Navigator.of(context).maybePop(),
                icon: const Icon(
                  Icons.close,
                  size: 22,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.errorContainer.withValues(alpha: 0.45),
              shape: BoxShape.circle,
            ),
            child: Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainer,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.logout,
                size: 26,
                color: AppColors.errorSoft,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Log Out of SiteRelay?',
            style: AppTextStyles.headlineMd(),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Are you sure you want to end your active session? Any unsaved incident telemetry drafts and logs will be preserved on this device.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.lg),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Row(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.secondaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        profile.avatarInitials,
                        style: AppTextStyles.labelLg(
                          color: AppColors.onSecondaryContainer,
                        ),
                      ),
                    ),
                    Positioned(
                      right: -1,
                      bottom: -1,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: AppColors.tertiary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.surfaceContainerLow,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              profile.fullName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.labelLg(),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              'SRE Lead',
                              style: AppTextStyles.labelSm(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        profile.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.cloud_done,
                        size: 14,
                        color: AppColors.tertiary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        companyShort,
                        style: AppTextStyles.dataMono(
                          fontSize: 11,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              const Icon(
                Icons.verified_user_outlined,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    text: 'Offline telemetry sync cache: ',
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
                    ),
                    children: [
                      TextSpan(
                        text: '3 pending packets queued',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const TextSpan(text: '.'),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton.icon(
              onPressed: _isSigningOut ? null : _confirmLogout,
              icon: _isSigningOut
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.onError,
                      ),
                    )
                  : const Icon(Icons.power_settings_new, size: 20),
              label: Text(
                _isSigningOut ? 'Signing Out...' : 'Confirm & Log Out',
                style: AppTextStyles.labelLg(color: AppColors.onError),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.errorSoft,
                foregroundColor: AppColors.onError,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton(
              onPressed: _isSigningOut
                  ? null
                  : (widget.onDismiss ??
                        () => Navigator.of(context).maybePop()),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.surfaceContainer,
                foregroundColor: AppColors.onSurface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
              ),
              child: Text(
                'Cancel & Return',
                style: AppTextStyles.labelLg(color: AppColors.onSurface),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
