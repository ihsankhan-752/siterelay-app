import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/company_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/company_form_sections.dart';
import 'widgets/edit_company_header_card.dart';

/// Edit company settings & danger zone screen (`siterelay_edit_company`).
class EditCompanyScreen extends StatefulWidget {
  const EditCompanyScreen({super.key});

  @override
  State<EditCompanyScreen> createState() => _EditCompanyScreenState();
}

class _EditCompanyScreenState extends State<EditCompanyScreen> {
  final _formKey = GlobalKey<FormState>();
  late CompanyModel _company;
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  late String _selectedTimezone;
  late bool _escalationBypass;
  late bool _hasCustomLogo;

  @override
  void initState() {
    super.initState();
    _company = AppLists.companies.first;
    _nameController = TextEditingController(text: _company.name);
    _descController = TextEditingController(text: _company.description);
    _selectedTimezone = AppLists.companyTimezones.contains(_company.timezone)
        ? _company.timezone
        : AppLists.companyTimezones.first;
    _escalationBypass = _company.criticalEscalationBypass;
    _hasCustomLogo = _company.hasCustomLogo;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _onNameChanged(String _) {
    setState(() {});
  }

  void _toggleLogo() {
    setState(() => _hasCustomLogo = !_hasCustomLogo);
  }

  void _setLogo(bool value) {
    setState(() => _hasCustomLogo = value);
  }

  void _onTimezoneChanged(String? value) {
    if (value == null) return;
    setState(() => _selectedTimezone = value);
  }

  void _onEscalationChanged(bool value) {
    setState(() => _escalationBypass = value);
  }

  String? _validateCompanyName(String? value) {
    return Validators.requiredField(value, fieldName: 'Company name');
  }

  void _copySlugUrl() {
    Clipboard.setData(
      ClipboardData(text: 'https://siterelay.io/${_company.slug}'),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Slug URL copied')),
    );
  }

  void _cancel() {
    Navigator.of(context).maybePop();
  }

  void _handleSave() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _company = _company.copyWith(
        name: _nameController.text.trim(),
        description: _descController.text.trim(),
        timezone: _selectedTimezone,
        criticalEscalationBypass: _escalationBypass,
        hasCustomLogo: _hasCustomLogo,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Workspace settings saved (200 OK).')),
    );
    Navigator.of(context).maybePop();
  }

  Future<void> _confirmDangerAction({required bool isDelete}) async {
    final confirmed = await showCompanyDangerConfirmDialog(
      context,
      company: _company,
      isDelete: isDelete,
    );
    if (!confirmed || !mounted) return;

    if (isDelete) {
      if (AppLists.companies.length <= 1) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cannot delete the only remaining workspace.'),
          ),
        );
        return;
      }
      Navigator.of(context).maybePop();
    } else {
      setState(() {
        _company = _company.copyWith(status: CompanyStatus.archived);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Workspace archived. Telemetry workers paused.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
                                _company.workspaceCode,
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
                    EditCompanyIdentityHeaderCard(
                      company: _company,
                      hasCustomLogo: _hasCustomLogo,
                      onToggleLogo: _toggleLogo,
                      onSelectLogo: () => _setLogo(true),
                      onRemoveLogo: () => _setLogo(false),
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
                            validator: _validateCompanyName,
                            onChanged: _onNameChanged,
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
                                    'siterelay.io/${_company.slug}',
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.dataMono(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: _copySlugUrl,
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
                            items: AppLists.companyTimezones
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
                            onChanged: _onTimezoneChanged,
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
                                  onChanged: _onEscalationChanged,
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
                      onPressed: _cancel,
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
