// ============================================================
// screens/onboarding3_screen.dart
// ============================================================

import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../themes/app_colors.dart';
import '../widgets/onboarding_scaffold.dart';

class Onboarding3Screen extends StatelessWidget {
  const Onboarding3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      pageIndex: 2,
      icon: Icons.sos_outlined,
      iconColor: AppColors.primary,
      bgColor: const Color(0xFFFFF8F0),
      title: 'One-Tap SOS Alert',
      titleEmoji: '🆘',
      description:
          'Send instant SOS alerts with your location to emergency services and personal contacts. Works even with poor connectivity.',
      onNext: () => Navigator.of(context)
          .pushReplacementNamed(AppConstants.routeLogin),
      nextLabel: 'Get Started',
    );
  }
}
