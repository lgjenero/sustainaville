# Flutter & dependency upgrade (step 1 of the App Store prep)

## Why
The 2024 prototype is pinned to Flutter 3.22.3 with 2024 dependencies. Before the redesign, the
on-device AI work (flutter_edge_ai, as in whodunit) and App Store builds, the project needs a current
toolchain. This step is mechanical: same game, same behaviour, current versions.

## Goals
- `fvm use 3.50.1` (same as whodunit), Dart ^3.14.
- Every dependency on its latest major; code migrated (Riverpod 3, Freezed 3, Flame 1.38,
  flutter_lints 6, Firebase latest, etc.).
- iOS deployment target 15.0, macOS 14.0 (what flutter_edge_ai needs later; matches whodunit).
- `flutter analyze` clean of errors; codegen regenerated; iOS simulator and macOS builds succeed;
  the app launches to the menu.

## Non-goals
- No gameplay, AI, visual or Firebase-removal changes. Gemini stays (latest `google_generative_ai`)
  until step 3 replaces it. Known prototype bugs are left for the redesign.
- Android / web / Windows are not verified.

## Approaches
- Upgrade in place, all majors at once (chosen): the codebase is ~150 files; one migration pass is
  cheaper than staged upgrades through intermediate versions.
- Staged (Flutter first, then libs): more checkpoints, more total work, no real benefit here.
- Fresh `flutter create` and port: overkill before the redesign decides what survives.

## Left to the builder
Exact versions (whatever `pub upgrade --major-versions` resolves), lint fixes, deprecated API swaps.
