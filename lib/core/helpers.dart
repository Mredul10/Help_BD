// ============================================================
// core/helpers.dart
// Utility functions used across the app
// ============================================================

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppHelpers {
  AppHelpers._();

  /// Format DateTime to readable string
  static String formatDate(DateTime dt) =>
      DateFormat('dd MMM yyyy, hh:mm a').format(dt);

  /// Show a snackbar with given message
  static void showSnack(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  /// Returns color badge for blood group
  static Color bloodGroupColor(String bg) {
    switch (bg) {
      case 'A+':  return const Color(0xFFE53935);
      case 'A-':  return const Color(0xFFD81B60);
      case 'B+':  return const Color(0xFF8E24AA);
      case 'B-':  return const Color(0xFF5E35B1);
      case 'AB+': return const Color(0xFF1E88E5);
      case 'AB-': return const Color(0xFF00897B);
      case 'O+':  return const Color(0xFF43A047);
      case 'O-':  return const Color(0xFFE65100);
      default:    return Colors.grey;
    }
  }

  /// Validate Bangladeshi phone number (01XXXXXXXXX)
  static bool isValidBDPhone(String phone) {
    final regex = RegExp(r'^01[3-9]\d{8}$');
    return regex.hasMatch(phone);
  }

  /// Generate a simple readable ID
  static String generateId() =>
      DateTime.now().millisecondsSinceEpoch.toString();
}
