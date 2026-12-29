import 'package:another_stepper_plus_example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the example app steps through every demo', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    for (var i = 0; i < orderSteps.length; i++) {
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
  });
}
