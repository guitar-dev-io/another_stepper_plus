import 'package:material_ui/material_ui.dart';

import 'stepper_data.dart';

const ColorFilter _greyScaleColorFilter = ColorFilter.matrix(<double>[
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0, 0, 0, 1, 0,
]);

class StepperDot extends StatelessWidget {
  /// Default stepper dot
  const StepperDot({
    required this.index,
    required this.totalLength,
    required this.activeIndex,
    super.key,
  });

  final int index;
  final int totalLength;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final color = (index <= activeIndex) ? Colors.blue : Colors.grey;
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
    this.iconHeight,
    this.iconWidth,
    super.key,
  });

  final StepperData item;
  final int index;
  final int totalLength;
  final int activeIndex;
  final double? iconHeight;
  final double? iconWidth;

  @override
  Widget build(BuildContext context) {
    final dot = SizedBox(
      height: iconHeight,
      width: iconWidth,
      child:
          item.iconWidget ??
          StepperDot(
            index: index,
            totalLength: totalLength,
            activeIndex: activeIndex,
          ),
    );
    if (index <= activeIndex || item.iconWidget != null) return dot;
    return ColorFiltered(colorFilter: _greyScaleColorFilter, child: dot);
  }
}
