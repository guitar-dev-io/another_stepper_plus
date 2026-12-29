import 'package:material_ui/material_ui.dart';

import 'stepper_data.dart';
import 'stepper_dot.dart';
import 'stepper_styles.dart';

class VerticalStepperItem extends StatelessWidget {
  /// Stepper Item to show vertical stepper
  const VerticalStepperItem({
    required this.item,
    required this.index,
    required this.totalLength,
    required this.gap,
    required this.activeIndex,
    required this.isInverted,
    required this.activeBarColor,
    required this.inActiveBarColor,
    required this.activeDotColor,
    required this.inActiveDotColor,
    required this.barWidth,
    required this.iconHeight,
    required this.iconWidth,
    super.key,
  });

  final StepperData item;
  final int index;
  final int totalLength;
  final int activeIndex;
  final double gap;
  final bool isInverted;
  final Color activeBarColor;
  final Color inActiveBarColor;
  final Color activeDotColor;
  final Color inActiveDotColor;
  final double barWidth;
  final double iconHeight;
  final double iconWidth;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: isInverted
          ? getInvertedChildren(context)
          : getChildren(context),
    );
  }

  List<Widget> getChildren(BuildContext context) {
    return [
      Column(
        children: [
          Container(
            color: index == 0
                ? Colors.transparent
                : (index <= activeIndex ? activeBarColor : inActiveBarColor),
            width: barWidth,
            height: gap,
          ),
          DotProvider(
            activeIndex: activeIndex,
            index: index,
            item: item,
            totalLength: totalLength,
            activeColor: activeDotColor,
            inActiveColor: inActiveDotColor,
            iconHeight: iconHeight,
            iconWidth: iconWidth,
          ),
          Container(
            color: index == totalLength - 1
                ? Colors.transparent
                : (index < activeIndex ? activeBarColor : inActiveBarColor),
            width: barWidth,
            height: gap,
          ),
        ],
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Column(
          crossAxisAlignment: isInverted
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            if (item.title != null)
              Text(
                item.title!.text,
                textAlign: TextAlign.start,
                style: item.title!.textStyle ?? defaultTitleStyle(context),
              ),
            if (item.subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                item.subtitle!.text,
                textAlign: TextAlign.start,
                style:
                    item.subtitle!.textStyle ?? defaultSubtitleStyle(context),
              ),
            ],
          ],
        ),
      ),
    ];
  }

  List<Widget> getInvertedChildren(BuildContext context) =>
      getChildren(context).reversed.toList();
}
