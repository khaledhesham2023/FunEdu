import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Text(
          'Profile tab',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
