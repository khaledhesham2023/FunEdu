import 'package:material_ui/material_ui.dart';

class ShopPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shop')),
      body: Center(
        child: Text('Shop tab', style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}
