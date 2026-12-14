import 'package:material_ui/material_ui.dart';

class SignInPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Center(
        child: Text('Sign in', style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}
