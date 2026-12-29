import 'package:another_stepper_plus/another_stepper_plus.dart';
import 'package:another_stepper_plus/src/stepper_dot.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

List<StepperData> _steps() => [
  StepperData(title: StepperText('One'), subtitle: StepperText('first')),
  StepperData(title: StepperText('Two')),
  StepperData(title: StepperText('Three')),
];

Future<void> _pump(WidgetTester tester, Widget stepper, {ThemeData? theme}) =>
    tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(body: SingleChildScrollView(child: stepper)),
      ),
    );

/// The fill color of each default dot, in step order.
List<Color?> _dotColors(WidgetTester tester) => [
  for (final dot in find.byType(StepperDot).evaluate())
    (tester
                .widgetList<Container>(
                  find.descendant(
                    of: find.byWidget(dot.widget),
                    matching: find.byType(Container),
                  ),
                )
                .last
                .decoration!
            as BoxDecoration)
        .color,
];

/// The color of each half bar, in step order.
List<Color?> _barColors(WidgetTester tester) => [
  for (final bar in tester.widgetList<Container>(find.byType(Container)))
    if (bar.decoration == null) bar.color,
];

void main() {
  for (final axis in Axis.values) {
    group(axis.name, () {
      testWidgets('dots are blue and grey by default', (tester) async {
        await _pump(
          tester,
          AnotherStepper(
            stepperDirection: axis,
            activeIndex: 1,
            stepperList: _steps(),
          ),
        );
        expect(_dotColors(tester), [Colors.blue, Colors.blue, Colors.grey]);
      });

      testWidgets('dot colors are applied unfiltered', (tester) async {
        await _pump(
          tester,
          AnotherStepper(
            stepperDirection: axis,
            activeIndex: 1,
            activeDotColor: Colors.green,
            inActiveDotColor: Colors.orange,
            stepperList: _steps(),
          ),
        );
        expect(_dotColors(tester), [Colors.green, Colors.green, Colors.orange]);
        expect(
          find.descendant(
            of: find.byType(AnotherStepper),
            matching: find.byType(ColorFiltered),
          ),
          findsNothing,
        );
      });

      testWidgets('bar colors do not change the dots', (tester) async {
        await _pump(
          tester,
          AnotherStepper(
            stepperDirection: axis,
            activeIndex: 1,
            activeBarColor: Colors.green,
            inActiveBarColor: Colors.orange,
            stepperList: _steps(),
          ),
        );
        expect(_barColors(tester), [
          Colors.transparent,
          Colors.green,
          Colors.green,
          Colors.orange,
          Colors.orange,
          Colors.transparent,
        ]);
        expect(_dotColors(tester), [Colors.blue, Colors.blue, Colors.grey]);
      });

      testWidgets('iconWidget replaces the default dot', (tester) async {
        await _pump(
          tester,
          AnotherStepper(
            stepperDirection: axis,
            iconHeight: 32,
            iconWidth: 30,
            stepperList: [
              StepperData(iconWidget: const Icon(Icons.home)),
              StepperData(),
            ],
          ),
        );
        expect(find.byType(StepperDot), findsOneWidget);
        expect(tester.getSize(find.byType(Icon)), const Size(30, 32));
      });

      for (final theme in [ThemeData.light(), ThemeData.dark()]) {
        testWidgets('text uses the ${theme.brightness.name} theme', (
          tester,
        ) async {
          await _pump(
            tester,
            AnotherStepper(
              stepperDirection: axis,
              stepperList: [
                ..._steps(),
                StepperData(
                  title: StepperText(
                    'Custom',
                    textStyle: const TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
            theme: theme,
          );
          Color? color(String text) =>
              tester.widget<Text>(find.text(text)).style!.color;
          expect(color('One'), theme.colorScheme.onSurface);
          expect(color('first'), theme.colorScheme.onSurfaceVariant);
          expect(color('Custom'), Colors.red);
        });
      }

      testWidgets('the title is above the subtitle', (tester) async {
        for (final inverted in [false, true]) {
          await _pump(
            tester,
            AnotherStepper(
              stepperDirection: axis,
              inverted: inverted,
              stepperList: _steps(),
            ),
          );
          expect(
            tester.getCenter(find.text('One')).dy,
            lessThan(tester.getCenter(find.text('first')).dy),
            reason: 'inverted: $inverted',
          );
        }
      });

      testWidgets('inverted moves the text past the dot', (tester) async {
        double offset() {
          final delta =
              tester.getCenter(find.text('One')) -
              tester.getCenter(find.byType(StepperDot).first);
          return axis == Axis.horizontal ? delta.dy : -delta.dx;
        }

        Widget stepper({required bool inverted}) => AnotherStepper(
          stepperDirection: axis,
          inverted: inverted,
          stepperList: _steps(),
        );

        await _pump(tester, stepper(inverted: false));
        expect(offset(), isNegative);
        await _pump(tester, stepper(inverted: true));
        expect(offset(), isPositive);
      });
    });
  }

  testWidgets('an empty step list builds', (tester) async {
    await _pump(
      tester,
      const AnotherStepper(stepperDirection: Axis.vertical, stepperList: []),
    );
    expect(find.byType(StepperDot), findsNothing);
  });
}
