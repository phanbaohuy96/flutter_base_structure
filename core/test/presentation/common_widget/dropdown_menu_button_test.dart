import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Hosts a [DropdownMenuButton] whose value is owned by the parent, the way
/// screens use it: `onChanged` reports the pick and the parent rebuilds the
/// button with the new `value`.
Widget _host({
  required ValueSetter<String?> onChanged,
  VoidCallback? onTap,
}) {
  String? value = 'a';
  return MaterialApp(
    home: Scaffold(
      body: StatefulBuilder(
        builder: (context, setState) => Column(
          children: [
            Text('value: $value'),
            DropdownMenuButton<String>(
              customButton: const Text('open'),
              items: const ['a', 'b'],
              value: value,
              itemBuilder: (item) => Text('item $item'),
              onTap: onTap,
              onChanged: (next) {
                onChanged(next);
                setState(() => value = next);
              },
            ),
          ],
        ),
      ),
    ),
  );
}

/// The value DropdownButton2 shows as selected, read from the listenable that
/// DropdownMenuButton feeds from its `value`.
String? _selectedValue(WidgetTester tester) {
  final dropdown = tester.widget<DropdownButton2<String>>(
    find.byType(DropdownButton2<String>),
  );
  return dropdown.valueListenable!.value;
}

void main() {
  testWidgets('reports the picked item and follows the new parent value', (
    tester,
  ) async {
    String? reported;
    var opened = 0;
    await tester.pumpWidget(
      _host(onChanged: (value) => reported = value, onTap: () => opened++),
    );
    expect(_selectedValue(tester), 'a');

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(opened, 1);

    await tester.tap(find.text('item b').last);
    await tester.pumpAndSettle();

    expect(reported, 'b');
    expect(find.text('value: b'), findsOneWidget);
    expect(_selectedValue(tester), 'b');
    expect(tester.takeException(), isNull);
  });
}
