import 'package:material_ui/material_ui.dart';

class LeaderboardPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard')),
      body: Center(
        child: Text(
          'Leaderboard tab',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
