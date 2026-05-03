import 'package:flutter/material.dart';

class AppColors {
  // Primary palette
  static const Color primary = Color(0xFF2261F2);
  static const Color primaryDark = Color(0xFF1750D4);
  static const Color primaryLight = Color(0xFFE8EEFF);

  // Accent
  static const Color accent = Color(0xFF00C896);
  static const Color secondary = Color(0xFF8B5CF6);

  // Backgrounds
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);

  // Text
  static const Color textPrimary = Color(0xFF1C1C21);
  static const Color textSecondary = Color(0xFF8C8C99);
  static const Color textTertiary = Color(0xFF9CA3AF);

  // Semantic
  static const Color error = Color(0xFFF04545);
  static const Color warning = Color(0xFFF7BF45);
  static const Color success = Color(0xFF00C896);

  // Borders & dividers
  static const Color border = Color(0xFFE5E5EC);

  // Splash screen gradient
  static const Color splashDark = Color(0xFF0A1628);
  static const Color splashLight = Color(0xFF1a2d5a);

  // Card gradients
  static const List<Color> cardGradient1 = [Color(0xFF2261F2), Color(0xFF5B8DEF)];
  static const List<Color> cardGradient2 = [Color(0xFF00C896), Color(0xFF00A896)];
  static const List<Color> cardGradient3 = [Color(0xFF8B5CF6), Color(0xFFA78BFA)];
  static const List<Color> cardGradient4 = [Color(0xFFF59E0B), Color(0xFFFBBF24)];
  static const List<Color> cardGradient5 = [Color(0xFFEF4444), Color(0xFFF87171)];

  static const List<List<Color>> cardGradients = [
    cardGradient1,
    cardGradient2,
    cardGradient3,
    cardGradient4,
    cardGradient5,
  ];

  static LinearGradient getGradient(int index) {
    final gradient = cardGradients[index % cardGradients.length];
    return LinearGradient(
      colors: gradient,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  static LinearGradient get primaryGradient => const LinearGradient(
    colors: [primary, Color(0xFF5B8DEF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get splashGradient => const LinearGradient(
    colors: [splashDark, splashLight],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static LinearGradient get headerGradient => const LinearGradient(
    colors: [primary, Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get scanWidgetGradient => const LinearGradient(
    colors: [Color(0xFF1a2d5a), Color(0xFF0A1628)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
