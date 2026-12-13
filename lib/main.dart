import 'package:funedu/core/theme/app_theme.dart';
import 'package:funedu/features/theme_demo.dart';
import 'package:funedu/features/widget_gallery.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const FunEduApp());
}

class FunEduApp extends StatefulWidget {
  const new({super.key});

  @override
  State<FunEduApp> createState() => _FunEduAppState();
}

class _FunEduAppState extends State<FunEduApp> {

  ThemeMode _mode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _mode,
      debugShowCheckedModeBanner: false,
      home: const WidgetGallery(),
    );
  }

  void _toggleTheme() {
    final phoneIsDark =
        MediaQuery.maybePlatformBrightnessOf(context) == Brightness.dark;
    final isCurrentlyDark = switch(_mode){
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => phoneIsDark
    };
    setState(() {
      _mode = isCurrentlyDark ? ThemeMode.light : ThemeMode.dark;
    });
  }
}
