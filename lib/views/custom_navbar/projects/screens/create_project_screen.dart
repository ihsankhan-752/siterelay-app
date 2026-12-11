import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/auth_controller.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/project_controller.dart';
import '../../../utils/validators.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/project_form_fields.dart';

/// Create new project workspace screen (`siterelay_create_project`).
class CreateProjectScreen extends StatefulWidget {
  const CreateProjectScreen({super.key});

  @override
  State<CreateProjectScreen> createState() => _CreateProjectScreenState();
}

class _CreateProjectScreenState extends State<CreateProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Telemetry Pipeline v3');
  final _descController = TextEditingController();
  final _startDateController = TextEditingController(text: 'Nov 01, 2024');
  final _endDateController = TextEditingController(text: 'Dec 31, 2024');
  bool _hasCustomBanner = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(TextEditingController target, DateTime initial) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null && mounted) {
      setState(() => target.text = formatProjectDate(picked));
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSubmitting = true);

    final leadName = context.read<AuthController>().currentUser?.fullName ??
        'Alex Morgan';
    final created = context.read<ProjectController>().createProject(
          name: _nameController.text,
          description: _descController.text,
          startDateLabel: _startDateController.text,
          endDateLabel: _endDateController.text,
          hasCustomBanner: _hasCustomBanner,
          leadName: leadName,
        );

    if (!mounted) return;
    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Project "${created.name}" created')),
      );
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.projectOverview,
      arguments: created.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final companyName = context.select<CompanyController, String>(
      (c) => c.activeCompany.name.toUpperCase(),
    );
    final leadName = context.select<AuthController, String>(
      (c) => c.currentUser?.fullName ?? 'Alex Morgan',
    );

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Create Project',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TelemetryStatusPill(
                        label: '$companyName • WORKSPACE PROJECT',
                        dotColor: AppColors.tertiary,
                        textColor: AppColors.onSurfaceVariant,
                        backgroundColor: AppColors.surfaceContainerHigh,
                        useMonospace: false,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Create New Project',
                        style: AppTextStyles.headlineMd(),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Set up a new project initiative, define milestones, and assign your initial project team.',
                        style: AppTextStyles.bodyMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _CreateProjectDropzone(
                        isSelected: _hasCustomBanner,
                        onTap: () {
                          setState(() => _hasCustomBanner = !_hasCustomBanner);
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppTextField(
                        label: 'Project Name *',
                        trailingLabel: Text(
                          'Required',
                          style: AppTextStyles.labelSm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        hintText: 'e.g., Telemetry Pipeline v3',
                        controller: _nameController,
                        prefixIcon: Icons.folder_outlined,
                        fillColor: AppColors.surfaceContainer,
                        validator: (value) => Validators.requiredField(
                          value,
                          fieldName: 'Project name',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ProjectDescriptionField(
                        controller: _descController,
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        children: [
                          Expanded(
                            child: ProjectDatePickerField(
                              label: 'Start Date',
                              controller: _startDateController,
                              icon: Icons.calendar_today,
                              onPickDate: () => _pickDate(
                                _startDateController,
                                DateTime(2024, 11, 1),
                              ),
                              validator: (value) => Validators.requiredField(
                                value,
                                fieldName: 'Start date',
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: ProjectDatePickerField(
                              label: 'Target End Date',
                              controller: _endDateController,
                              icon: Icons.event_available_outlined,
                              onPickDate: () => _pickDate(
                                _endDateController,
                                DateTime(2024, 12, 31),
                              ),
                              validator: (value) => Validators.requiredField(
                                value,
                                fieldName: 'Target end date',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text('Project Status', style: AppTextStyles.labelLg()),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusXl,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 10,
                                      height: 10,
                                      decoration: const BoxDecoration(
                                        color: AppColors.secondary,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Planning (Default)',
                                      style: AppTextStyles.labelLg(),
                                    ),
                                  ],
                                ),
                                const Icon(
                                  Icons.tune,
                                  size: 20,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Padding(
                              padding: const EdgeInsets.only(left: 18),
                              child: Text(
                                'New projects start in Planning phase until tasks are assigned and scheduled.',
                                style: AppTextStyles.bodySm(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusXl,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.14),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.verified_user_outlined,
                                size: 17,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Project Creator Assignment',
                                    style: AppTextStyles.labelMd(
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'You ($leadName) will automatically become the initial Project Manager for this project.',
                                    style: AppTextStyles.bodySm(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        title: 'Create Project',
                        trailingIcon: Icons.arrow_forward,
                        isLoading: _isSubmitting,
                        height: AppSpacing.inputHeight,
                        onPressed: _submit,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        title: 'Cancel',
                        backgroundColor: AppColors.transparent,
                        foregroundColor: AppColors.onSurfaceVariant,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreateProjectDropzone extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const _CreateProjectDropzone({
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xl,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.6)
                      : AppColors.transparent,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Icon(
                      isSelected
                          ? Icons.check_circle_outline
                          : Icons.add_photo_alternate_outlined,
                      size: 26,
                      color: isSelected
                          ? AppColors.onPrimary
                          : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    isSelected
                        ? 'Telemetry Cover Selected'
                        : 'Upload Project Icon / Banner',
                    style: AppTextStyles.labelLg(),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'SVG, PNG or JPG (max 2MB) • 16:9 or square recommended',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest
                      .withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Text(
                  isSelected ? 'Attached' : 'Optional',
                  style: AppTextStyles.labelSm(
                    color: isSelected
                        ? AppColors.tertiary
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
