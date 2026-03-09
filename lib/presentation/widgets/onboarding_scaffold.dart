// ============================================================
// presentation/widgets/onboarding_scaffold.dart
// Shared scaffold used by all three onboarding screens
// ============================================================

import 'package:flutter/material.dart';
import '../themes/app_colors.dart';

class OnboardingScaffold extends StatelessWidget {
  final int pageIndex;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String title;
  final String titleEmoji;
  final String description;
  final VoidCallback onNext;
  final VoidCallback? onSkip;
  final String nextLabel;

  const OnboardingScaffold({
    super.key,
    required this.pageIndex,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.title,
    required this.titleEmoji,
    required this.description,
    required this.onNext,
    this.onSkip,
    this.nextLabel = 'Next',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 20),
              if (onSkip != null)
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: onSkip,
                    child: const Text('Skip',
                        style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ),
              const Spacer(),
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 90, color: iconColor),
              ),
              const SizedBox(height: 40),
              Text(
                '$titleEmoji $title',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              // Page indicator dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == pageIndex ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == pageIndex
                          ? AppColors.primary
                          : AppColors.divider,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onNext,
                  child: Text(nextLabel),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
