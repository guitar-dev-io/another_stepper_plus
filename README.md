# another_stepper_plus

Maintained fork of the discontinued [`another_stepper`](https://pub.dev/packages/another_stepper) (1.2.2). Horizontal and vertical stepper widgets for Flutter. Original work by Black Noir, MIT licensed.

## Install

```yaml
dependencies:
  another_stepper_plus:
    git:
      url: https://github.com/guitar-dev-io/another_stepper_plus.git
```

## Usage

```dart
import 'package:another_stepper_plus/another_stepper_plus.dart';

AnotherStepper(
  stepperDirection: Axis.vertical,
  activeIndex: 1,
  stepperList: [
    StepperData(title: StepperText('Ordered'), subtitle: StepperText('10:00')),
    StepperData(title: StepperText('Washing')),
    StepperData(title: StepperText('Delivered')),
  ],
)
```
