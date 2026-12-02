import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const FunEduApp());
}

class FunEduApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fun Edu',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const Scaffold(body: Center(child: Text('Fun Edu'))),
    );
  }
}
