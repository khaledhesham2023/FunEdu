import 'package:funedu/core/theme/app_theme.dart';
import 'package:funedu/features/theme_demo.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const FunEduApp());
}

class FunEduApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      home: const Scaffold(body: ThemeDemo()),
    );
  }
}
