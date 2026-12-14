import 'package:material_ui/material_ui.dart';

class SplashPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('FunEdu', style: Theme.of(context).textTheme.headlineLarge),
      ),
    );
  }
}
