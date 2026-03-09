// ============================================================
// presentation/themes/app_colors.dart
// Medical theme: red, white, light blue
// ============================================================

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary      = Color(0xFFD32F2F); // deep red
  static const Color primaryLight = Color(0xFFFF6659);
  static const Color primaryDark  = Color(0xFF9A0007);

  static const Color accent       = Color(0xFF1565C0); // deep blue
  static const Color accentLight  = Color(0xFF5E92F3);

  static const Color background   = Color(0xFFF5F7FA);
  static const Color surface      = Color(0xFFFFFFFF);
  static const Color cardBg       = Color(0xFFFFFFFF);

  static const Color textPrimary  = Color(0xFF1A1A2E);
  static const Color textSecondary= Color(0xFF6B7280);
  static const Color textHint     = Color(0xFF9CA3AF);

  static const Color success      = Color(0xFF2E7D32);
  static const Color warning      = Color(0xFFF57F17);
  static const Color error        = Color(0xFFC62828);
  static const Color info         = Color(0xFF0277BD);

  static const Color divider      = Color(0xFFE5E7EB);
  static const Color shadow       = Color(0x1A000000);

  // Gradient for SOS / urgent elements
  static const LinearGradient sosGradient = LinearGradient(
    colors: [Color(0xFFD32F2F), Color(0xFFB71C1C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFFD32F2F), Color(0xFF1565C0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF0F4FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
