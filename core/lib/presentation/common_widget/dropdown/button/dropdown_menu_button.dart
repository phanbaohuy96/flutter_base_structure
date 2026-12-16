import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:material_ui/material_ui.dart';

export 'package:dropdown_button2/dropdown_button2.dart';

typedef DropdownItemBuilder<T> = Widget Function(T item);

class DropdownMenuButton<T> extends StatefulWidget {
  const DropdownMenuButton({
    super.key,
    required this.customButton,
    required this.items,
    this.value,
    required this.itemBuilder,
    this.onChanged,
    this.onTap,
    this.dropdownHeight = kMinInteractiveDimension * 6,
    this.itemHeight = kMinInteractiveDimension,
    this.dropdownStyleData,
    this.menuItemStyleData = const MenuItemStyleData(),
  });

  final Widget customButton;
  final List<T> items;
  final T? value;
  final DropdownItemBuilder<T> itemBuilder;
  final ValueChanged<T?>? onChanged;
  final void Function()? onTap;
  final double dropdownHeight;

  /// Height of each menu item. dropdown_button2 4 sets it per item instead of
  /// through `MenuItemStyleData.height`.
  final double itemHeight;
  final DropdownStyleData? dropdownStyleData;
  final MenuItemStyleData menuItemStyleData;

  @override
  State<DropdownMenuButton<T>> createState() => _DropdownMenuButtonState<T>();
}

class _DropdownMenuButtonState<T> extends State<DropdownMenuButton<T>> {
  late final ValueNotifier<T?> _valueNotifier = ValueNotifier<T?>(
    widget.value,
  );

  @override
  void didUpdateWidget(covariant DropdownMenuButton<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    // ValueNotifier only notifies when the value actually changes.
    _valueNotifier.value = widget.value;
  }

  @override
  void dispose() {
    _valueNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<T>(
        customButton: widget.customButton,
        items: [
          ...widget.items.map(
            (e) => DropdownItem<T>(
              value: e,
              height: widget.itemHeight,
              child: widget.itemBuilder(e),
            ),
          ),
        ],
        valueListenable: _valueNotifier,
        onChanged: (value) {
          widget.onChanged?.call(value);
        },
        onMenuStateChange: (isOpen) {
          if (isOpen) {
            widget.onTap?.call();
          }
        },
        dropdownStyleData:
            widget.dropdownStyleData ??
            DropdownStyleData(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              padding: EdgeInsets.zero,
              scrollPadding: EdgeInsets.zero,
              elevation: 2,
              maxHeight: widget.dropdownHeight,
              offset: const Offset(0, -5),
            ),
        menuItemStyleData: widget.menuItemStyleData,
      ),
    );
  }
}
