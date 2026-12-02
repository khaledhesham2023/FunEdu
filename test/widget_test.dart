import 'package:flutter_test/flutter_test.dart';
import 'package:funedu/main.dart';

void main() {
  testWidgets('Shows app name', (tester) async {
    await tester.pumpWidget(const FunEduApp());
    expect(find.text('Fun Edu'), findsOneWidget);
  });
}
