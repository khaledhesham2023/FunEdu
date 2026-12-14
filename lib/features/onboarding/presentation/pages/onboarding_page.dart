import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Onboarding')),
      body: Center(
        child: Text(
          'Onboarding',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
