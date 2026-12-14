import 'package:material_ui/material_ui.dart';

class LearnPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learn')),
      body: Center(
        child: Text('Learn tab', style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}
