## Unreleased

- **Breaking —** the re-exported `go_router` moved from 16.x to 18.x, which
  detects material_ui's `MaterialApp` and builds `MaterialPage`s again (16.x
  fell back to `NoTransitionPage`). Requires Flutter 3.50. 17.0's breaking
  change: navigation inside a `ShellRoute` / `StatefulShellRoute` now also
  notifies the root `GoRouter` observers. The template has no shell routes;
  if you add one, pass `notifyRootObserver: false` to keep the app's shared
  `myNavigatorObserver` history to root-navigator routes.

## 1.0.0

- Added GoRouter-backed navigation helpers and `CustomRouter` conversion.
- Added route-provider generation with `@FlRouteProvider` discovery.
- Added runtime route-provider interceptors for app/flavor/feature filtering.
- Added debug validation for duplicate route paths and route names.
