import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../widgets/buttons/secondary_button.dart';

/// Two-column SSO provider buttons (Google and Enterprise SSO).
class SocialAuthRow extends StatelessWidget {
  final VoidCallback? onGoogleTap;
  final VoidCallback? onEnterpriseSsoTap;

  const SocialAuthRow({
    super.key,
    this.onGoogleTap,
    this.onEnterpriseSsoTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SecondaryButton(
            title: 'Google',
            backgroundColor: AppColors.surfaceContainer,
            foregroundColor: AppColors.onSurface,
            leading: const SizedBox(
              width: 18,
              height: 18,
              child: CustomPaint(painter: _GoogleLogoPainter()),
            ),
            onPressed: onGoogleTap,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: SecondaryButton(
            title: 'Enterprise SSO',
            backgroundColor: AppColors.surfaceContainer,
            foregroundColor: AppColors.onSurface,
            leading: const Icon(
              Icons.key_outlined,
              size: 18,
              color: AppColors.primary,
            ),
            onPressed: onEnterpriseSsoTap,
          ),
        ),
      ],
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  const _GoogleLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.42;
    const strokeWidth = 3.2;

    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawArc(
      rect,
      -0.4,
      1.6,
      false,
      Paint()
        ..color = AppColors.googleBlue
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
    canvas.drawArc(
      rect,
      1.2,
      1.4,
      false,
      Paint()
        ..color = AppColors.googleGreen
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
    canvas.drawArc(
      rect,
      2.6,
      1.1,
      false,
      Paint()
        ..color = AppColors.googleYellow
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
    canvas.drawArc(
      rect,
      3.7,
      1.9,
      false,
      Paint()
        ..color = AppColors.googleRed
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    canvas.drawLine(
      Offset(center.dx, center.dy),
      Offset(center.dx + radius, center.dy),
      Paint()
        ..color = AppColors.googleBlue
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
