import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../widgets/profile_secondary_widgets.dart';

/// Route-accessible modal wrapper for `siterelay_logout_confirmation`.
class LogoutConfirmationModalScreen extends StatelessWidget {
  const LogoutConfirmationModalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceDim.withValues(alpha: 0.9),
      body: Align(
        alignment: Alignment.bottomCenter,
        child: SafeArea(
          top: false,
          child: LogoutConfirmationSheet(
            onDismiss: () => Navigator.of(context).pop(),
          ),
        ),
      ),
    );
  }
}
