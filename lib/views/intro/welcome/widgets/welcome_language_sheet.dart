import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/lists/app_lists.dart';

/// Bottom sheet allowing workspace language selection on `WelcomeScreen`.
class WelcomeLanguageSheet extends StatelessWidget {
  final String selectedLanguage;
  final ValueChanged<String> onSelected;

  const WelcomeLanguageSheet({
    super.key,
    required this.selectedLanguage,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Workspace Language', style: AppTextStyles.headlineSm()),
            const SizedBox(height: AppSpacing.md),
            ...AppLists.welcomeLanguages.map(
              (lang) => ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                title: Text(lang, style: AppTextStyles.labelLg()),
                trailing: selectedLanguage == lang
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () {
                  onSelected(lang);
                  Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
