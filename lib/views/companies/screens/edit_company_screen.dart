import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/dashboard_controller.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/company_form_sections.dart';

/// Edit company settings & danger zone screen (`siterelay_edit_company`).
class EditCompanyScreen extends StatefulWidget {
  const EditCompanyScreen({super.key});

  @override
  State<EditCompanyScreen> createState() => _EditCompanyScreenState();
}

class _EditCompanyScreenState extends State<EditCompanyScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  late String _selectedTimezone;
  late bool _escalationBypass;
  late bool _hasCustomLogo;

  static const List<String> _timezones = [
    'UTC-08:00 (Pacific Time - US & Canada)',
    'UTC-05:00 (Eastern Time - US & Canada)',
    'UTC+00:00 (Greenwich Mean Time - London)',
    'UTC+01:00 (Central European Time - Berlin)',
    'UTC+09:00 (Japan Standard Time - Tokyo)',
  ];

  @override
  void initState() {
    super.initState();
    final company = context.read<CompanyController>().activeCompany;
    _nameController = TextEditingController(text: company.name);
    _descController = TextEditingController(text: company.description);
    _selectedTimezone = _timezones.contains(company.timezone)
        ? company.timezone
        : _timezones.first;
    _escalationBypass = company.criticalEscalationBypass;
    _hasCustomLogo = company.hasCustomLogo;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final companyController = context.read<CompanyController>();
    final dashboardController = context.read<DashboardController>();

    companyController.updateActiveCompany(
      name: _nameController.text,
      description: _descController.text,
      timezone: _selectedTimezone,
      criticalEscalationBypass: _escalationBypass,
      hasCustomLogo: _hasCustomLogo,
    );

    final updated = companyController.activeCompany;
    dashboardController.switchCompany(
      name: updated.shortName,
      initials: updated.initials,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Workspace settings saved (200 OK).')),
    );
    Navigator.of(context).maybePop();
  }

  Future<void> _confirmDangerAction({required bool isDelete}) async {
    final companyController = context.read<CompanyController>();
    final dashboardController = context.read<DashboardController>();
    final company = companyController.activeCompany;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        title: Text(
          isDelete ? 'Delete Company?' : 'Archive Workspace?',
          style: AppTextStyles.headlineSm(),
        ),
        content: Text(
          isDelete
              ? 'Owner verification required: Permanently delete ${company.name}?'
              : 'Archiving ${company.name} halts all monitoring workers.',
          style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              isDelete ? 'Delete' : 'Archive',
              style: AppTextStyles.labelLg(color: AppColors.errorSoft),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    if (isDelete) {
      if (companyController.companies.length <= 1) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cannot delete the only remaining workspace.'),
          ),
        );
        return;
      }
      companyController.deleteActiveCompany();
      final nextActive = companyController.activeCompany;
      dashboardController.switchCompany(
        name: nextActive.shortName,
        initials: nextActive.initials,
      );
      Navigator.of(context).maybePop();
    } else {
      companyController.archiveActiveCompany();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Workspace archived. Telemetry workers paused.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final company = context.watch<CompanyController>().activeCompany;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Edit Company',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.md,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              'WORKSPACE ID ',
                              style: AppTextStyles.labelSm(),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerLow,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusDefault,
                                ),
                              ),
                              child: Text(
                                company.workspaceCode,
                                style: AppTextStyles.dataMono(
                                  fontSize: 12,
                                  color: AppColors.primaryFixedDim,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: _handleSave,
                          child: Text(
                            'Save',
                            style: AppTextStyles.labelLg(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Row(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 76,
                                height: 76,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: _hasCustomLogo
                                      ? AppColors.primaryContainer
                                      : AppColors.secondaryContainer,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusXxl,
                                  ),
                                ),
                                child: _hasCustomLogo
                                    ? const Icon(
                                        Icons.hub,
                                        size: 36,
                                        color: AppColors.onPrimaryContainer,
                                      )
                                    : Text(
                                        company.initials,
                                        style: AppTextStyles.headlineMd(
                                          color: AppColors.onSecondaryContainer,
                                        ).copyWith(fontWeight: FontWeight.w700),
                                      ),
                              ),
                              Positioned(
                                right: -4,
                                bottom: -4,
                                child: Material(
                                  color: AppColors.primary,
                                  shape: const CircleBorder(),
                                  child: InkWell(
                                    customBorder: const CircleBorder(),
                                    onTap: () => setState(
                                      () => _hasCustomLogo = !_hasCustomLogo,
                                    ),
                                    child: const SizedBox(
                                      width: 28,
                                      height: 28,
                                      child: Icon(
                                        Icons.photo_camera_outlined,
                                        size: 15,
                                        color: AppColors.onPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        company.shortName,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.headlineSm(),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const Icon(
                                      Icons.verified,
                                      size: 17,
                                      color: AppColors.primary,
                                    ),
                                  ],
                                ),
                                Text(
                                  'Global production clusters',
                                  style: AppTextStyles.bodySm(),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                Row(
                                  children: [
                                    _LogoMiniAction(
                                      icon: Icons.upload,
                                      label: 'Change',
                                      onTap: () => setState(
                                        () => _hasCustomLogo = true,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    _LogoMiniAction(
                                      icon: Icons.delete_outline,
                                      label: 'Remove',
                                      isMuted: true,
                                      onTap: () => setState(
                                        () => _hasCustomLogo = false,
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
                    const SizedBox(height: AppSpacing.lg),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: AppColors.tertiary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'WORKSPACE STATUS: ${company.status.name.toUpperCase()}',
                                    style: AppTextStyles.labelSm(
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceContainer,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusFull,
                                  ),
                                ),
                                child: Text(
                                  company.planLabel,
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: _TelemetryMiniTile(
                                  label: 'Created Date',
                                  value: company.establishedDate,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: _TelemetryMiniTile(
                                  label: 'SRE Seats In Use',
                                  value: company.seatsLabel,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextField(
                            label: 'Company Name *',
                            trailingLabel: Text(
                              '${_nameController.text.length}/40',
                              style: AppTextStyles.dataMono(
                                fontSize: 11,
                                color: AppColors.outline,
                              ),
                            ),
                            hintText: 'Acme Corporation',
                            controller: _nameController,
                            fillColor: AppColors.surfaceContainer,
                            suffixIcon: const Icon(
                              Icons.apartment,
                              size: 20,
                              color: AppColors.outlineVariant,
                            ),
                            validator: (val) => Validators.requiredField(
                              val,
                              fieldName: 'Company name',
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          Row(
                            children: [
                              Text(
                                'Company URL Slug',
                                style: AppTextStyles.labelMd(
                                  color: AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '(Fixed)',
                                style: AppTextStyles.labelSm(
                                  color: AppColors.outline,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Container(
                            height: 48,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLowest,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusXl,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.lock_outline,
                                  size: 18,
                                  color: AppColors.outline,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    'siterelay.io/${company.slug}',
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.dataMono(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    Clipboard.setData(
                                      ClipboardData(
                                        text:
                                            'https://siterelay.io/${company.slug}',
                                      ),
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Slug URL copied'),
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.content_copy,
                                    size: 18,
                                    color: AppColors.outline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.info_outline,
                                size: 14,
                                color: AppColors.outline,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Changing workspace slug requires domain migration support and SRE redirect validation.',
                                  style: AppTextStyles.bodySm(
                                    color: AppColors.outline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            label: 'Company Description',
                            hintText: 'Describe your organization...',
                            controller: _descController,
                            maxLines: 3,
                            fillColor: AppColors.surfaceContainer,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          Text(
                            'Organization Timezone & Locale',
                            style: AppTextStyles.labelMd(
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedTimezone,
                            dropdownColor: AppColors.surfaceContainerHigh,
                            icon: const Icon(
                              Icons.expand_more,
                              color: AppColors.outline,
                            ),
                            style: AppTextStyles.bodyMd(),
                            decoration: const InputDecoration(
                              fillColor: AppColors.surfaceContainer,
                              filled: true,
                            ),
                            items: _timezones
                                .map(
                                  (tz) => DropdownMenuItem<String>(
                                    value: tz,
                                    child: Text(
                                      tz,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedTimezone = val);
                              }
                            },
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainer,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusXl,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Critical Escalation Bypass',
                                        style: AppTextStyles.labelMd(
                                          color: AppColors.onSurface,
                                        ),
                                      ),
                                      Text(
                                        'Notify workspace owner on SEV-1 failure',
                                        style: AppTextStyles.bodySm(),
                                      ),
                                    ],
                                  ),
                                ),
                                Switch.adaptive(
                                  value: _escalationBypass,
                                  activeThumbColor: AppColors.onPrimary,
                                  activeTrackColor: AppColors.primaryContainer,
                                  onChanged: (val) =>
                                      setState(() => _escalationBypass = val),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    CompanyDangerZoneCard(
                      onArchive: () => _confirmDangerAction(isDelete: false),
                      onDelete: () => _confirmDangerAction(isDelete: true),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    PrimaryButton(
                      title: 'Save Changes',
                      leadingIcon: Icons.save_outlined,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimary,
                      height: AppSpacing.inputHeight,
                      onPressed: _handleSave,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SecondaryButton(
                      title: 'Cancel',
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.outline,
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoMiniAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isMuted;
  final VoidCallback onTap;

  const _LogoMiniAction({
    required this.icon,
    required this.label,
    this.isMuted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = isMuted ? AppColors.outline : AppColors.onSurface;
    return Material(
      color: isMuted
          ? AppColors.surfaceContainerLow
          : AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: 4),
              Text(label, style: AppTextStyles.labelMd(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TelemetryMiniTile extends StatelessWidget {
  final String label;
  final String value;

  const _TelemetryMiniTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.bodySm()),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.dataMono(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
