import 'package:material_ui/material_ui.dart';

import 'horizontal_stepper.dart';
import 'stepper_data.dart';
import 'vertical_stepper.dart';

class AnotherStepper extends StatelessWidget {
  /// Customizable horizontal or vertical stepper, selected by [stepperDirection].
  const AnotherStepper({
    required this.stepperList,
    required this.stepperDirection,
    this.verticalGap = 40,
    this.activeIndex = 0,
    this.inverted = false,
    this.activeBarColor = Colors.blue,
    this.inActiveBarColor = Colors.grey,
    this.activeDotColor = Colors.blue,
    this.inActiveDotColor = Colors.grey,
    this.barThickness = 2,
    this.iconHeight = 20,
    this.iconWidth = 20,
    super.key,
  }) : assert(verticalGap >= 0, 'verticalGap must be >= 0');

  final List<StepperData> stepperList;

  /// Gap between items when using [Axis.vertical].
  final double verticalGap;

  /// Steps up to and including this index are highlighted.
  final int activeIndex;

  final Axis stepperDirection;

  /// Inverts the stepper with text that is being used.
  final bool inverted;

  final Color activeBarColor;
  final Color inActiveBarColor;

  /// Color of the default dot for steps up to and including [activeIndex].
  ///
  /// Has no effect on steps with a [StepperData.iconWidget].
  final Color activeDotColor;

  /// Color of the default dot for steps after [activeIndex].
  ///
  /// Has no effect on steps with a [StepperData.iconWidget].
  final Color inActiveDotColor;

  /// Bar width/thickness/height.
  final double barThickness;

  final double iconHeight;
  final double iconWidth;

  @override
  Widget build(BuildContext context) {
    var crossAxisAlign = stepperDirection == Axis.horizontal
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;
    if (inverted) {
      crossAxisAlign = crossAxisAlign == CrossAxisAlignment.end
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end;
    }
    return Flex(
      crossAxisAlignment: crossAxisAlign,
      direction: stepperDirection,
      children: List.generate(stepperList.length, _getPreferredStepper),
    );
  }

  Widget _getPreferredStepper(int index) {
    if (stepperDirection == Axis.horizontal) {
      return HorizontalStepperItem(
        index: index,
        item: stepperList[index],
        totalLength: stepperList.length,
        activeIndex: activeIndex,
        isInverted: inverted,
        inActiveBarColor: inActiveBarColor,
        activeBarColor: activeBarColor,
        activeDotColor: activeDotColor,
        inActiveDotColor: inActiveDotColor,
        barHeight: barThickness,
        iconHeight: iconHeight,
        iconWidth: iconWidth,
      );
    }
    return VerticalStepperItem(
      index: index,
      item: stepperList[index],
      totalLength: stepperList.length,
      gap: verticalGap,
      activeIndex: activeIndex,
      isInverted: inverted,
      inActiveBarColor: inActiveBarColor,
      activeBarColor: activeBarColor,
      activeDotColor: activeDotColor,
      inActiveDotColor: inActiveDotColor,
      barWidth: barThickness,
      iconHeight: iconHeight,
      iconWidth: iconWidth,
    );
  }
}
