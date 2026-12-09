import 'dart:async';

import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/brand/site_relay_logo_mark.dart';
import '../widgets/splash_progress_bar.dart';

/// Initial telemetry handshake splash screen (`siterelay_splash`).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        _navigationTimer = Timer(const Duration(milliseconds: 350), () {
          if (!mounted) return;
          Navigator.of(context).pushReplacementNamed(AppRoutes.welcome);
        });
      }
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          Positioned(
            top: -90,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryContainer.withValues(alpha: 0.08),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenMargin,
                vertical: AppSpacing.xl,
              ),
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  const SiteRelayLogoMark(
                    size: 72,
                    containerPadding: 10,
                    showContainer: true,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'SiteRelay',
                        style: AppTextStyles.headlineLg().copyWith(
                          fontSize: 32,
                          height: 1.2,
                        ),
                      ),
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(left: 6, bottom: 7),
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryContainer.withValues(
                                alpha: 0.75,
                              ),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'WORK TOGETHER. DELIVER BETTER.',
                    style: AppTextStyles.labelMd(
                      color: AppColors.onSurfaceVariant,
                    ).copyWith(letterSpacing: 1.1),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const TelemetryStatusPill(label: 'SYNCHRONIZING MESH'),
                  const Spacer(flex: 3),
                  SplashProgressBar(controller: _controller),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
