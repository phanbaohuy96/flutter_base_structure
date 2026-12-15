import 'package:material_ui/material_ui.dart';

class TextScaleFixed extends StatelessWidget {
  final double scaleFixedFactor;
  final Widget child;

  const TextScaleFixed({
    super.key,
    this.scaleFixedFactor = 1,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(scaleFixedFactor)),
      child: child,
    );
  }
}
