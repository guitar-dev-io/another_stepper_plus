import 'package:another_stepper_plus/another_stepper_plus.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const ExampleApp());

/// A named [AnotherStepper] configuration.
class Demo {
  const Demo(this.id, this.title, this.build);

  /// File name of the matching screenshot, without its extension.
  final String id;
  final String title;

  /// Builds the stepper with the given `activeIndex`.
  final Widget Function(int activeIndex) build;
}

/// Every feature of the package, one demo each.
final List<Demo> demos = [
  Demo('horizontal', 'Horizontal', horizontal),
  Demo('vertical', 'Vertical', vertical),
  Demo('horizontal_inverted', 'Horizontal, inverted', horizontalInverted),
  Demo('vertical_inverted', 'Vertical, inverted', verticalInverted),
  Demo('bar_style', 'Bar colors and thickness', barStyle),
  Demo('dot_colors', 'Dot colors', dotColors),
  Demo('custom_icons', 'Custom icons', customIcons),
  Demo('text_styles', 'Text styles', textStyles),
  Demo('vertical_gap', 'Vertical gap, titles only', verticalGap),
];

final List<StepperData> orderSteps = [
  StepperData(title: StepperText('Ordered'), subtitle: StepperText('10:00')),
  StepperData(title: StepperText('Washing'), subtitle: StepperText('10:30')),
  StepperData(title: StepperText('Delivered'), subtitle: StepperText('12:00')),
];

Widget horizontal(int activeIndex) => AnotherStepper(
  stepperDirection: Axis.horizontal,
  activeIndex: activeIndex,
  stepperList: orderSteps,
);

Widget vertical(int activeIndex) => AnotherStepper(
  stepperDirection: Axis.vertical,
  activeIndex: activeIndex,
  stepperList: orderSteps,
);

Widget horizontalInverted(int activeIndex) => AnotherStepper(
  stepperDirection: Axis.horizontal,
  inverted: true,
  activeIndex: activeIndex,
  stepperList: orderSteps,
);

Widget verticalInverted(int activeIndex) => AnotherStepper(
  stepperDirection: Axis.vertical,
  inverted: true,
  activeIndex: activeIndex,
  stepperList: orderSteps,
);

Widget barStyle(int activeIndex) => AnotherStepper(
  stepperDirection: Axis.horizontal,
  activeIndex: activeIndex,
  activeBarColor: Colors.green,
  inActiveBarColor: Colors.orange.shade200,
  barThickness: 6,
  stepperList: orderSteps,
);

Widget dotColors(int activeIndex) => AnotherStepper(
  stepperDirection: Axis.horizontal,
  activeIndex: activeIndex,
  activeDotColor: Colors.green,
  inActiveDotColor: Colors.orange,
  activeBarColor: Colors.green,
  inActiveBarColor: Colors.orange.shade200,
  stepperList: orderSteps,
);

Widget customIcons(int activeIndex) {
  // A custom iconWidget is shown as is, so color it from the active index.
  Widget icon(int index, IconData data) => DecoratedBox(
    decoration: BoxDecoration(
      color: index <= activeIndex ? Colors.deepPurple : Colors.grey,
      shape: BoxShape.circle,
    ),
    child: Icon(data, color: Colors.white, size: 22),
  );

  return AnotherStepper(
    stepperDirection: Axis.horizontal,
    activeIndex: activeIndex,
    activeBarColor: Colors.deepPurple,
    iconHeight: 40,
    iconWidth: 40,
    stepperList: [
      StepperData(
        title: StepperText('Ordered'),
        iconWidget: icon(0, Icons.shopping_cart),
      ),
      StepperData(
        title: StepperText('Washing'),
        iconWidget: icon(1, Icons.local_laundry_service),
      ),
      StepperData(
        title: StepperText('Delivered'),
        iconWidget: icon(2, Icons.home),
      ),
    ],
  );
}

Widget textStyles(int activeIndex) => AnotherStepper(
  stepperDirection: Axis.vertical,
  activeIndex: activeIndex,
  stepperList: [
    StepperData(
      title: StepperText(
        'Ordered',
        textStyle: const TextStyle(
          fontSize: 18,
          color: Colors.indigo,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: StepperText(
        'Your order has been placed',
        textStyle: const TextStyle(
          color: Colors.teal,
          fontStyle: FontStyle.italic,
        ),
      ),
    ),
    StepperData(
      title: StepperText(
        'Cancelled',
        textStyle: const TextStyle(
          fontSize: 18,
          color: Colors.red,
          decoration: TextDecoration.lineThrough,
        ),
      ),
    ),
  ],
);

Widget verticalGap(int activeIndex) => AnotherStepper(
  stepperDirection: Axis.vertical,
  activeIndex: activeIndex,
  verticalGap: 8,
  stepperList: [
    StepperData(title: StepperText('Ordered')),
    StepperData(title: StepperText('Washing')),
    StepperData(title: StepperText('Delivered')),
  ],
);

/// Shows all [demos]; the button moves every stepper to its next step.
class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  int _activeIndex = 1;

  void _nextStep() {
    setState(() => _activeIndex = (_activeIndex + 1) % orderSteps.length);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('another_stepper_plus')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final demo in demos) ...[
                Text(
                  demo.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                demo.build(_activeIndex),
                const Divider(height: 48),
              ],
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _nextStep,
          tooltip: 'Next step',
          child: const Icon(Icons.arrow_forward),
        ),
      ),
    );
  }
}
