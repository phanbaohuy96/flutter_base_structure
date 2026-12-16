import 'package:fl_utils/fl_utils.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: materialUiBridgeBuilder,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Plugin FL UI'),
        ),
        body: const Center(
          child: Text(''),
        ),
      ),
    );
  }
}
