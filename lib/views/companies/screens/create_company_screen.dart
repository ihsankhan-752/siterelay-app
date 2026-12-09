import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/dashboard_controller.dart';
import '../../../utils/validators.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/company_form_sections.dart';

/// Create new company workspace screen (`siterelay_create_company`).
class CreateCompanyScreen extends StatefulWidget {
  const CreateCompanyScreen({super.key});

  @override
  State<CreateCompanyScreen> createState() => _CreateCompanyScreenState();
}

class _CreateCompanyScreenState extends State<CreateCompanyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Hyperion Dynamics');
  final _slugController = TextEditingController(text: 'hyperion-dynamics');
  final _descController = TextEditingController(
    text: 'Distributed cloud systems and high-throughput telemetry pipelines.',
  );

  bool _slugManuallyEdited = false;
  bool _hasMockLogo = false;

  @override
  void dispose() {
    _nameController.dispose();
    _slugController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _syncSlugFromName(String name) {
    if (_slugManuallyEdited) return;
    final generated = name
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s-]'), '')
        .replaceAll(RegExp(r'\s+'), '-');
    _slugController.text = generated;
  }

  void _handleCreate() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final companyController = context.read<CompanyController>();
    final dashboardController = context.read<DashboardController>();

    final created = companyController.createCompany(
      name: _nameController.text,
      slug: _slugController.text,
      description: _descController.text,
      hasCustomLogo: _hasMockLogo,
    );

    dashboardController.switchCompany(
      name: created.shortName,
      initials: created.initials,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Workspace "${created.name}" created.')),
    );
    Navigator.of(context).pushReplacementNamed(AppRoutes.companyOverview);
  }

  @override
  Widget build(BuildContext context) {
    final slugValid = RegExp(r'^[a-z0-9-]+$').hasMatch(_slugController.text);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Create Company',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.xs,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const TelemetryStatusPill(
                          label: 'STEP 1 OF 2',
                          dotColor: AppColors.tertiary,
                          textColor: AppColors.tertiary,
                          useMonospace: false,
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).maybePop(),
                          child: Text(
                            'Cancel',
                            style: AppTextStyles.labelMd(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Text(
                          'Create New Company',
                          style: AppTextStyles.headlineMd(),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.domain_add,
                          size: 20,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Set up a shared workspace for your organization to '
                      'collaborate on projects, track tasks, and manage team '
                      'members.',
                      style: AppTextStyles.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXxl,
                        ),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CompanyLogoUploadZone(
                              hasLogo: _hasMockLogo,
                              onTap: () {
                                setState(() => _hasMockLogo = !_hasMockLogo);
                              },
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppTextField(
                              label: 'Company Name *',
                              hintText: 'e.g. Acme Corporation',
                              controller: _nameController,
                              prefixIcon: Icons.business_outlined,
                              fillColor: AppColors.surfaceContainerLow,
                              validator: (val) => Validators.requiredField(
                                val,
                                fieldName: 'Company name',
                              ),
                              onChanged: (val) {
                                _syncSlugFromName(val);
                                setState(() {});
                              },
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Row(
                              children: [
                                const Icon(
                                  Icons.link,
                                  size: 16,
                                  color: AppColors.secondary,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Workspace Slug & URL',
                                  style: AppTextStyles.labelMd(
                                    color: AppColors.onSurface,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerLow,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusXl,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    'siterelay.io/',
                                    style: AppTextStyles.dataMono(
                                      color: AppColors.outline,
                                    ),
                                  ),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _slugController,
                                      style: AppTextStyles.dataMono(
                                        color: AppColors.primary,
                                      ),
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        filled: false,
                                        contentPadding: EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                      ),
                                      onChanged: (_) {
                                        _slugManuallyEdited = true;
                                        setState(() {});
                                      },
                                      validator: (val) {
                                        final trimmed = val?.trim() ?? '';
                                        if (trimmed.isEmpty) {
                                          return 'Slug is required';
                                        }
                                        if (!RegExp(
                                          r'^[a-z0-9-]+$',
                                        ).hasMatch(trimmed)) {
                                          return 'Use lowercase letters, numbers, and hyphens';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  Icon(
                                    slugValid
                                        ? Icons.check_circle
                                        : Icons.error_outline,
                                    size: 18,
                                    color: slugValid
                                        ? AppColors.tertiary
                                        : AppColors.errorSoft,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Unique web handle for company routing and invite links. Lowercase letters, numbers, and hyphens only.',
                              style: AppTextStyles.bodySm(),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppTextField(
                              label: 'Company Description',
                              trailingLabel: Text(
                                '${_descController.text.length} / 200',
                                style: AppTextStyles.labelSm(),
                              ),
                              hintText:
                                  'Brief description of your organization and operational focus...',
                              controller: _descController,
                              maxLines: 3,
                              fillColor: AppColors.surfaceContainerLow,
                              onChanged: (_) => setState(() {}),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Container(
                              padding: const EdgeInsets.all(AppSpacing.md),
                              decoration: BoxDecoration(
                                color: AppColors.secondaryContainer.withValues(
                                  alpha: 0.3,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusXl,
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: AppColors.secondaryContainer,
                                      borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusLg,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.verified_user_outlined,
                                      size: 16,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Starter Core Enterprise',
                                          style: AppTextStyles.labelMd(
                                            color: AppColors.onSurface,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Includes unlimited projects, RBAC governance, and 14-day team audit trail.',
                                          style: AppTextStyles.bodySm(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      children: [
                        Expanded(
                          child: _FeatureThumbnailCard(
                            title: 'Multi-Region',
                            subtitle: 'Real-time sync',
                            icon: Icons.public,
                            accentColor: AppColors.tertiary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _FeatureThumbnailCard(
                            title: 'Zero-Trust',
                            subtitle: 'RBAC & Audit',
                            assetPath: 'assets/images/company_shield.png',
                            icon: Icons.security,
                            accentColor: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    PrimaryButton(
                      title: 'Create Company',
                      leadingIcon: Icons.add_business_outlined,
                      height: AppSpacing.inputHeight,
                      onPressed: _handleCreate,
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

class _FeatureThumbnailCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? assetPath;
  final IconData icon;
  final Color accentColor;

  const _FeatureThumbnailCard({
    required this.title,
    required this.subtitle,
    this.assetPath,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            clipBehavior: Clip.antiAlias,
            child: assetPath != null
                ? Image.asset(
                    assetPath!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(icon, size: 20, color: accentColor),
                  )
                : Icon(icon, size: 20, color: accentColor),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMd(color: AppColors.onSurface),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelSm(color: accentColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
