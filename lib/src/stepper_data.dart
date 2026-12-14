import 'package:material_ui/material_ui.dart';

class StepperData {
  /// Use the constructor of [StepperData] to pass the data needed.
  StepperData({this.iconWidget, this.title, this.subtitle});

  /// title for the stepper
  final StepperText? title;

  /// subtitle for the stepper
  final StepperText? subtitle;

  final Widget? iconWidget;
}

class StepperText {
  StepperText(this.text, {this.textStyle});

  /// text for the stepper
  final String text;

  /// textStyle for stepper
  final TextStyle? textStyle;
}
