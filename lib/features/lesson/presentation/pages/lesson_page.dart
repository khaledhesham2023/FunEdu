import 'package:material_ui/material_ui.dart';

class LessonPage extends StatelessWidget {
  const new({required this.lessonId, super.key});

  final String lessonId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lesson')),
      body: Center(
        child: Text(
          'Lesson $lessonId',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
