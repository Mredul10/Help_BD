// ============================================================
// screens/onboarding1_screen.dart
// ============================================================

import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../themes/app_colors.dart';
import '../widgets/onboarding_scaffold.dart';

class Onboarding1Screen extends StatelessWidget {
  const Onboarding1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      pageIndex: 0,
      icon: Icons.bloodtype_outlined,
      iconColor: AppColors.primary,
      bgColor: const Color(0xFFFFF5F5),
      title: 'Find Blood Donors',
      titleEmoji: '🩸',
      description:
          'Instantly find verified blood donors near you across all districts of Bangladesh. Save lives with one tap.',
      onNext: () => Navigator.of(context)
          .pushReplacementNamed(AppConstants.routeOnboarding2),
      onSkip: () => Navigator.of(context)
          .pushReplacementNamed(AppConstants.routeLogin),
    );
  }
}
