import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppTextStyles {
  static TextStyle get _base => GoogleFonts.nunito();

  static TextStyle get displayLarge => _base.copyWith(
      fontSize: 48,
      fontWeight: FontWeight.w900,
      height: 1.1
  );

  static TextStyle get displayMedium => _base.copyWith(
      fontSize: 36,
      fontWeight: FontWeight.w900,
      height: 1.1
  );

  static TextStyle get headlineLarge => _base.copyWith(
      fontSize: 28,
      fontWeight: FontWeight.w800,
      height: 1.2
  );

  static TextStyle get headlineMedium => _base.copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w800,
      height: 1.2
  );

  static TextStyle get headlineSmall => _base.copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w800,
      height: 1.25
  );

  static TextStyle get titleLarge => _base.copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      height: 1.3
  );

  static TextStyle get titleMedium => _base.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.3
  );

  static TextStyle get titleSmall => _base.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      height: 1.3
  );

  static TextStyle get bodyLarge => _base.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.5
  );

  static TextStyle get bodyMedium => _base.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 1.5
  );

  static TextStyle get bodySmall => _base.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      height: 1.4
  );

  static TextStyle get labelLarge => _base.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w800,
    letterSpacing: 1,
  );

  static TextStyle get labelMedium => _base.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.8,
  );

  static TextStyle get labelSmall => _base.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.5,
  );

  static TextTheme get textTheme => TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall
  );
}
