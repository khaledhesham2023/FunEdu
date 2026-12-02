import 'package:material_ui/material_ui.dart';

abstract final class AppSpacing{
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
      horizontal: lg,
      vertical: lg)
  ;

  static const SizedBox gapH8 = SizedBox(width: sm);
  static const SizedBox gapH16 = SizedBox(width: lg);
  static const SizedBox gapV8 = SizedBox(height: sm);
  static const SizedBox gapV16 = SizedBox(height: lg);
  static const SizedBox gapV24 = SizedBox(height: xl);
}
