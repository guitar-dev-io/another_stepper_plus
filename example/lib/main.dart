import 'package:another_stepper_plus/another_stepper_plus.dart';
import 'package:material_ui/material_ui.dart';

import 'checkout_page.dart';
import 'delivery_page.dart';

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

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const GalleryPage(),
    );
  }
}

/// Links to the full screens and shows all [demos].
///
/// The button moves every demo to its next step.
class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  int _activeIndex = 1;

  void _nextStep() {
    setState(() => _activeIndex = (_activeIndex + 1) % orderSteps.length);
  }

  void _open(Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('another_stepper_plus')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card.outlined(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: const Icon(Icons.local_shipping),
                title: const Text('Parcel tracking'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(const DeliveryPage()),
              ),
            ),
            Card.outlined(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: const Text('Checkout flow'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(const CheckoutPage()),
              ),
            ),
            const SizedBox(height: 24),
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
    );
  }
}
