// ============================================================
// screens/onboarding2_screen.dart
// ============================================================

import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../themes/app_colors.dart';
import '../widgets/onboarding_scaffold.dart';

class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      pageIndex: 1,
      icon: Icons.local_shipping_outlined,
      iconColor: AppColors.info,
      bgColor: const Color(0xFFF0F6FF),
      title: 'Ambulance at Fingertips',
      titleEmoji: '🚑',
      description:
          'Access ambulance services across Bangladesh quickly. Find available drivers, vehicle numbers and call them instantly in any emergency.',
      onNext: () => Navigator.of(context)
          .pushReplacementNamed(AppConstants.routeOnboarding3),
      onSkip: () => Navigator.of(context)
          .pushReplacementNamed(AppConstants.routeLogin),
    );
  }
}
