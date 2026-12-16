import 'package:material_ui/material_ui.dart';

/// A `MaterialApp.builder` for apps whose dependencies still use the legacy
/// `package:flutter/material.dart` library.
///
/// It wraps [child] in [MaterialUiCompatibilityBridge], which gives those
/// legacy widgets the app's `colorScheme`, `textTheme`, `platform` and
/// `visualDensity`, plus legacy `MaterialLocalizations` / Cupertino / Widgets
/// localizations. Component themes (buttons, inputs, …), `useMaterial3` and
/// theme extensions are not carried over, so legacy widgets fall back to
/// default Material 3 styling for those parts until their packages migrate to
/// `material_ui`.
///
/// The bridge is deprecated in material_ui as a migration aid; keeping this the
/// only reference means removing it later is a single change.
Widget materialUiBridgeBuilder(BuildContext context, Widget? child) {
  // ignore: deprecated_member_use
  return MaterialUiCompatibilityBridge(
    child: child ?? const SizedBox.shrink(),
  );
}
