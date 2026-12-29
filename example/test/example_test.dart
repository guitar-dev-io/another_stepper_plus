import 'package:another_stepper_plus_example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> tap(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('parcel tracking runs through to delivered', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    await tap(tester, 'Parcel tracking');
    expect(find.text('Pending'), findsNWidgets(4));
    for (var i = 0; i < 4; i++) {
      await tap(tester, 'Simulate next update');
    }
    expect(find.text('Delivered at 11:05'), findsOneWidget);
    expect(find.text('Pending'), findsNothing);
  });

  testWidgets('checkout validates the address and places the order', (
    tester,
  ) async {
    await tester.pumpWidget(const ExampleApp());
    await tap(tester, 'Checkout flow');
    await tester.tap(find.byTooltip('Add one Canvas backpack'));
    await tap(tester, 'Continue');

    await tap(tester, 'Continue');
    expect(find.text('Required'), findsNWidgets(2));
    await tester.enterText(find.byType(TextFormField).first, 'Sam Lee');
    await tester.enterText(find.byType(TextFormField).last, '1 Main Street');
    await tap(tester, 'Continue');

    await tap(tester, 'Bank transfer');
    await tap(tester, 'Continue');
    expect(find.text('Sam Lee'), findsOneWidget);
    await tap(tester, 'Place order');
    expect(find.text('Total \$126, paid by bank transfer'), findsOneWidget);
  });

  testWidgets('the example app steps through every demo', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    for (var i = 0; i < orderSteps.length; i++) {
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
  });
}
