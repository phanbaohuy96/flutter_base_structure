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
              menuItemStyleData: MenuItemStyleData(
                selectedMenuItemBuilder: (context, child) =>
                    KeyedSubtree(key: _selectedKey, child: child),
              ),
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

/// Wraps the menu item DropdownButton2 renders as selected.
const _selectedKey = ValueKey('selected-menu-item');

/// The value DropdownButton2 shows as selected, read from the listenable that
/// DropdownMenuButton feeds from its `value`.
String? _selectedValue(WidgetTester tester) {
  final dropdown = tester.widget<DropdownButton2<String>>(
    find.byType(DropdownButton2<String>),
  );
  return dropdown.valueListenable!.value;
}

/// The open menu's item that DropdownButton2 marks as selected.
Finder _selectedMenuItem(String text) => find.descendant(
  of: find.byKey(_selectedKey),
  matching: find.text(text),
);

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
    expect(_selectedMenuItem('item a'), findsOneWidget);

    await tester.tap(find.text('item b').last);
    await tester.pumpAndSettle();

    expect(reported, 'b');
    expect(find.text('value: b'), findsOneWidget);
    expect(_selectedValue(tester), 'b');

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(_selectedMenuItem('item b'), findsOneWidget);
    expect(_selectedMenuItem('item a'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('applies itemHeight to every menu item', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DropdownMenuButton<String>(
            customButton: const Text('open'),
            items: const ['a', 'b'],
            itemHeight: 32,
            itemBuilder: (item) => Text('item $item'),
          ),
        ),
      ),
    );

    final items = tester
        .widget<DropdownButton2<String>>(find.byType(DropdownButton2<String>))
        .items!;
    expect(items.map((item) => item.height), everyElement(32));
  });
}
