import 'package:material_ui/material_ui.dart';

import 'stepper_data.dart';
import 'stepper_dot.dart';
import 'stepper_styles.dart';

class HorizontalStepperItem extends StatelessWidget {
  /// Stepper Item to show horizontal stepper
  const HorizontalStepperItem({
    required this.item,
    required this.index,
    required this.totalLength,
    required this.activeIndex,
    required this.isInverted,
    required this.activeBarColor,
    required this.inActiveBarColor,
    required this.activeDotColor,
    required this.inActiveDotColor,
    required this.barHeight,
    required this.iconHeight,
    required this.iconWidth,
    super.key,
  });

  final StepperData item;
  final int index;
  final int totalLength;
  final int activeIndex;
  final bool isInverted;
  final Color activeBarColor;
  final Color inActiveBarColor;
  final Color activeDotColor;
  final Color inActiveDotColor;
  final double barHeight;
  final double iconHeight;
  final double iconWidth;

  @override
  Widget build(BuildContext context) {
    final text = _buildText(context);
    final gap = SizedBox(
      height: item.subtitle != null ? 8 : (item.title != null ? 4 : 0),
    );
    return Flexible(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: isInverted
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        children: isInverted
            ? [_buildBar(), gap, ...text]
            : [...text, gap, _buildBar()],
      ),
    );
  }

  /// Title above subtitle, on either side of the bar.
  List<Widget> _buildText(BuildContext context) {
    return [
      if (item.title != null)
        Text(
          item.title!.text,
          textAlign: TextAlign.center,
          style: item.title!.textStyle ?? defaultTitleStyle(context),
        ),
      if (item.title != null && item.subtitle != null)
        const SizedBox(height: 4),
      if (item.subtitle != null)
        Text(
          item.subtitle!.text,
          textAlign: TextAlign.center,
          style: item.subtitle!.textStyle ?? defaultSubtitleStyle(context),
        ),
    ];
  }

  Widget _buildBar() {
    return Row(
      children: [
        Flexible(
          child: Container(
            color: index == 0
                ? Colors.transparent
                : (index <= activeIndex ? activeBarColor : inActiveBarColor),
            height: barHeight,
          ),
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
        Flexible(
          child: Container(
            color: index == totalLength - 1
                ? Colors.transparent
                : (index < activeIndex ? activeBarColor : inActiveBarColor),
            height: barHeight,
          ),
        ),
      ],
    );
  }
}
