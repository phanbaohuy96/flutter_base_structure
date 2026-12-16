import 'package:fl_utils/fl_utils.dart';
import 'package:material_ui/material_ui.dart';

import 'playground/theme_playground_screen.dart';

class ThemePlaygroundApp extends StatelessWidget {
  const ThemePlaygroundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: materialUiBridgeBuilder,
      title: 'fl_theme playground',
      home: ThemePlaygroundScreen(),
    );
  }
}
