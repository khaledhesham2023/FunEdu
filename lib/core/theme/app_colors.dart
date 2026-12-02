import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  // Brand
  static const Color primary = Color(0xFFFF2D6F); // pink CTA ("START PLAYING")
  static const Color primaryDark = Color(0xFFC8174F); // its 3D shadow
  static const Color secondary = Color(0xFF2F3FD9); // royal blue buttons/cards
  static const Color secondaryDark = Color(0xFF1C27A0);
  static const Color accent = Color(0xFFFFD21F); // yellow logo / highlights
  static const Color accentDark = Color(0xFFD9A800);
  static const Color purple = Color(0xFF8B3FD9); // word tiles
  static const Color purpleDark = Color(0xFF5E22A3);

  // Backgrounds
  static const Color navy900 = Color(0xFF0A0B3D); // dark screen bg
  static const Color navy800 = Color(0xFF13156B); // dark surface/cards
  static const Color navy700 = Color(0xFF1D2190);
  static const Color sky100 = Color(0xFFE6FAFF); // light screen bg
  static const Color sky300 = Color(0xFF8EE6F5); // cyan gradient
  static const Color mint200 = Color(0xFFB9F5D8); // mint gradient

  // Feedback
  static const Color success = Color(0xFF2ECC40); // correct answer
  static const Color successDark = Color(0xFF1F9A2E);
  static const Color error = Color(0xFFFF3B3B); // wrong answer
  static const Color errorDark = Color(0xFFC21F1F);
  static const Color warning = Color(0xFFFF9F1C);

  // Game items
  static const Color coin = Color(0xFFFFB800);
  static const Color gem = Color(0xFF1CB0F6);
  static const Color heart = Color(0xFFFF4B4B);
  static const Color streak = Color(0xFFFF9600);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey100 = Color(0xFFF2F4F8);
  static const Color grey300 = Color(0xFFD5D9E2);
  static const Color grey500 = Color(0xFF8A90A6);
  static const Color grey700 = Color(0xFF4A4F66);
  static const Color grey900 = Color(0xFF1C1E2B);

  // Gradients
  static const LinearGradient skyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [mint200, sky300, Color(0xFF6FA8FF)],
  );

  static const LinearGradient nightGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [navy900, navy800],
  );
}
