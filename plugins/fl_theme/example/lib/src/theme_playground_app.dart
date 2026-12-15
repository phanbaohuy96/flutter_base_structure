import 'package:material_ui/material_ui.dart';

import 'playground/theme_playground_screen.dart';

class ThemePlaygroundApp extends StatelessWidget {
  const ThemePlaygroundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // ignore: deprecated_member_use
      builder: (context, child) => MaterialUiCompatibilityBridge(child: child!),
      title: 'fl_theme playground',
      home: ThemePlaygroundScreen(),
    );
  }
}
