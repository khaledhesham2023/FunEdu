import 'package:material_ui/material_ui.dart';

abstract final class AppShadows {
  static List<BoxShadow> chunky(Color color, {double depth = 4}) => [
    BoxShadow(color: color, offset: Offset(0, depth)),
  ];

  static const List<BoxShadow> soft = [
    BoxShadow(color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 4)),
  ];
}
