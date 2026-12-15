import 'package:fl_theme/fl_theme.dart';
import 'package:material_ui/material_ui.dart';

class Separator extends StatelessWidget {
  const Separator({
    super.key,
    this.dashHeight = 1,
    this.dashWidth = 3,
    this.color,
  });
  final double dashHeight;
  final double dashWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color ?? context.themeColor.dividerColor;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        final dashHeight = this.dashHeight;
        final dashCount = (boxWidth / (2 * dashWidth)).floor();
        return Flex(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: dashHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(color: resolvedColor),
              ),
            );
          }),
        );
      },
    );
  }
}
