import 'package:flutter_test/flutter_test.dart';
import 'package:funedu/features/theme_demo.dart';
import 'package:funedu/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Shows app name', (tester) async {
    await tester.pumpWidget(const FunEduApp());
    expect(find.text('FunEdu'), findsOneWidget);
  });

  testWidgets('toggles to dark mode', (tester) async {
    await tester.pumpWidget(const FunEduApp());
    await tester.tap(find.byTooltip('Toggle theme'));
    await tester.pumpAndSettle();
    expect(
        Theme.of(tester.element(find.byType(ThemeDemo))).brightness,
        Brightness.dark);
  });
}
