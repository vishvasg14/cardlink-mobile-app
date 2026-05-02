import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF9D97FF);
  static const Color primaryDark = Color(0xFF4B44B2);

  static const Color secondary = Color(0xFFFF6584);
  static const Color secondaryLight = Color(0xFFFF8FA3);
  static const Color accent = Color(0xFFFFB347);
  static const Color accentLight = Color(0xFFFFD180);

  static const Color purple = Color(0xFFB388FF);
  static const Color purpleLight = Color(0xFFE1D5FF);
  static const Color coral = Color(0xFFFF7675);
  static const Color coralLight = Color(0xFFFFADAD);
  static const Color pink = Color(0xFFF48FB1);
  static const Color pinkLight = Color(0xFFFCE4EC);

  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color border = Color(0xFFE5E7EB);
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF8B7FFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
