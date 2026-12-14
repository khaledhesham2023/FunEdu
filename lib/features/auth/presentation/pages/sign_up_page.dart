import 'package:material_ui/material_ui.dart';

class SignUpPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: Center(
        child: Text('Sign up', style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}
