import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_routes.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../controllers/auth_controller.dart';
import '../../../../../controllers/project_controller.dart';
import '../../../../../utils/validators.dart';
import '../../../../../widgets/buttons/primary_button.dart';
import '../../../../../widgets/buttons/secondary_button.dart';
import '../../../../../widgets/navigation/app_top_bar.dart';
import '../../../../../widgets/text_fields/app_text_field.dart';
import '../../widgets/project_form_fields.dart';
import 'widgets/create_project_dropzone_widget.dart';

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

    final leadName =
        context.read<AuthController>().currentUser?.fullName ?? 'Alex Morgan';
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
    Navigator.of(
      context,
    ).pushReplacementNamed(AppRoutes.projectOverview, arguments: created.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Create Project', showBackButton: true),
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
                      CreateProjectDropzoneWidget(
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
                      const SizedBox(height: AppSpacing.xxl + 20),

                      PrimaryButton(
                        title: 'Create Project',
                        trailingIcon: Icons.arrow_forward,
                        isLoading: _isSubmitting,
                        height: AppSpacing.inputHeight,
                        onPressed: _submit,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SecondaryButton(
                        title: 'Cancel',
                        titleColor: AppColors.black,
                        backgroundColor: AppColors.googleRed,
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
