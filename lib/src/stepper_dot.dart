import 'package:material_ui/material_ui.dart';

import 'stepper_data.dart';

class StepperDot extends StatelessWidget {
  /// Default stepper dot
  const StepperDot({
    required this.index,
    required this.totalLength,
    required this.activeIndex,
    required this.activeColor,
    required this.inActiveColor,
    super.key,
  });

  final int index;
  final int totalLength;
  final int activeIndex;
  final Color activeColor;
  final Color inActiveColor;

  @override
  Widget build(BuildContext context) {
    final color = (index <= activeIndex) ? activeColor : inActiveColor;
    return Container(
      height: 18,
      width: 18,
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1),
        borderRadius: const BorderRadius.all(Radius.circular(30)),
      ),
      child: Container(
        height: 14,
        width: 14,
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: color, width: 1),
          borderRadius: const BorderRadius.all(Radius.circular(30)),
        ),
      ),
    );
  }
}

class DotProvider extends StatelessWidget {
  const DotProvider({
    required this.index,
    required this.activeIndex,
    required this.item,
    required this.totalLength,
    required this.activeColor,
    required this.inActiveColor,
    this.iconHeight,
    this.iconWidth,
    super.key,
  });

  final StepperData item;
  final int index;
  final int totalLength;
  final int activeIndex;
  final Color activeColor;
  final Color inActiveColor;
  final double? iconHeight;
  final double? iconWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: iconHeight,
      width: iconWidth,
      child:
          item.iconWidget ??
          StepperDot(
            index: index,
            totalLength: totalLength,
            activeIndex: activeIndex,
            activeColor: activeColor,
            inActiveColor: inActiveColor,
          ),
    );
  }
}
