## Unreleased

- **Breaking —** the re-exported `go_router` moved from 16.x to 18.x, which
  detects material_ui's `MaterialApp` and builds `MaterialPage`s again (16.x
  fell back to `NoTransitionPage`). 17.0's breaking change concerns only
  `ShellRoute` observers. Requires Flutter 3.50.

## 1.0.0

- Added GoRouter-backed navigation helpers and `CustomRouter` conversion.
- Added route-provider generation with `@FlRouteProvider` discovery.
- Added runtime route-provider interceptors for app/flavor/feature filtering.
- Added debug validation for duplicate route paths and route names.
