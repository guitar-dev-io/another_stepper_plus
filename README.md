# another_stepper_plus

Maintained fork of the discontinued [`another_stepper`](https://pub.dev/packages/another_stepper) (1.2.2). Horizontal and vertical stepper widgets for Flutter. Original work by Black Noir, MIT licensed.

## Install

```yaml
dependencies:
  another_stepper_plus: ^1.1.0
  material_ui: ^1.11.0
```

## Real-world screens

Both are complete, working screens in the example app.

| Parcel tracking | Checkout flow |
| --- | --- |
| ![Parcel tracking](screenshots/delivery.png) | ![Checkout flow](screenshots/checkout.png) |
| Vertical stepper with status icons and times. [Source](example/lib/delivery_page.dart) | Horizontal stepper driving a cart, address form, payment and review. [Source](example/lib/checkout_page.dart) |

## Examples

Every example below is in the runnable app in [`example/lib/main.dart`](example/lib/main.dart). They share these imports and steps:

```dart
import 'package:another_stepper_plus/another_stepper_plus.dart';
import 'package:material_ui/material_ui.dart';

final steps = [
  StepperData(title: StepperText('Ordered'), subtitle: StepperText('10:00')),
  StepperData(title: StepperText('Washing'), subtitle: StepperText('10:30')),
  StepperData(title: StepperText('Delivered'), subtitle: StepperText('12:00')),
];
```

### Horizontal

Steps up to and including `activeIndex` are highlighted.

![Horizontal](screenshots/horizontal.png)

```dart
AnotherStepper(
  stepperDirection: Axis.horizontal,
  activeIndex: 1,
  stepperList: steps,
)
```

### Vertical

Place it in a scrollable, or anywhere with enough height for all steps.

![Vertical](screenshots/vertical.png)

```dart
AnotherStepper(
  stepperDirection: Axis.vertical,
  activeIndex: 1,
  stepperList: steps,
)
```

### Horizontal, inverted

`inverted` puts the text below the bar, title first.

![Horizontal, inverted](screenshots/horizontal_inverted.png)

```dart
AnotherStepper(
  stepperDirection: Axis.horizontal,
  activeIndex: 1,
  inverted: true,
  stepperList: steps,
)
```

### Vertical, inverted

`inverted` puts the text to the left of the bar.

![Vertical, inverted](screenshots/vertical_inverted.png)

```dart
AnotherStepper(
  stepperDirection: Axis.vertical,
  activeIndex: 1,
  inverted: true,
  stepperList: steps,
)
```

### Bar colors and thickness

These options style the bars only. See dot colors below for the dots.

![Bar colors and thickness](screenshots/bar_style.png)

```dart
AnotherStepper(
  stepperDirection: Axis.horizontal,
  activeIndex: 1,
  activeBarColor: Colors.green,
  inActiveBarColor: Colors.orange.shade200,
  barThickness: 6,
  stepperList: steps,
)
```

### Dot colors

`activeDotColor` and `inActiveDotColor` color the default dots. Steps with an `iconWidget` are not affected.

![Dot colors](screenshots/dot_colors.png)

```dart
AnotherStepper(
  stepperDirection: Axis.horizontal,
  activeIndex: 1,
  activeDotColor: Colors.green,
  inActiveDotColor: Colors.orange,
  activeBarColor: Colors.green,
  inActiveBarColor: Colors.orange.shade200,
  stepperList: steps,
)
```

### Custom icons

Any widget can replace the default dot. It is shown as is, so color it from the active index yourself.

![Custom icons](screenshots/custom_icons.png)

```dart
const activeIndex = 1;

Widget icon(int index, IconData data) => DecoratedBox(
  decoration: BoxDecoration(
    color: index <= activeIndex ? Colors.deepPurple : Colors.grey,
    shape: BoxShape.circle,
  ),
  child: Icon(data, color: Colors.white, size: 22),
);

AnotherStepper(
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
)
```

### Text styles

Each title and subtitle takes its own `textStyle`. Without one, the colors come from the theme.

![Text styles](screenshots/text_styles.png)

```dart
AnotherStepper(
  stepperDirection: Axis.vertical,
  activeIndex: 1,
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
)
```

### Vertical gap, titles only

`verticalGap` is the bar length above and below each dot (vertical only). Titles and subtitles are optional.

![Vertical gap, titles only](screenshots/vertical_gap.png)

```dart
AnotherStepper(
  stepperDirection: Axis.vertical,
  activeIndex: 1,
  verticalGap: 8,
  stepperList: [
    StepperData(title: StepperText('Ordered')),
    StepperData(title: StepperText('Washing')),
    StepperData(title: StepperText('Delivered')),
  ],
)
```

### Dark mode

Default text colors follow the theme, so no extra options are needed.

![Dark mode](screenshots/dark_mode.png)

```dart
MaterialApp(
  theme: ThemeData.light(),
  darkTheme: ThemeData.dark(),
  home: Scaffold(
    body: AnotherStepper(
      stepperDirection: Axis.horizontal,
      activeIndex: 1,
      stepperList: steps,
    ),
  ),
)
```

## Regenerating the screenshots

```bash
cd example
flutter test --update-goldens tool/screenshots_test.dart
```
