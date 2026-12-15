import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:fl_theme/fl_theme.dart';

class Loading extends StatelessWidget {
  final Brightness? brightness;
  final double radius;

  const Loading({super.key, this.brightness, this.radius = 15});

  @override
  Widget build(BuildContext context) {
    return CupertinoTheme(
      data: CupertinoTheme.of(
        context,
      ).copyWith(brightness: brightness ?? context.theme.brightness),
      child: CupertinoActivityIndicator(radius: radius),
    );
  }
}
