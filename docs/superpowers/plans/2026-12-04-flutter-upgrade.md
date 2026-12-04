# Flutter & Dependency Upgrade Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Move Sustainaville from Flutter 3.22.3 / 2024 deps to Flutter 3.50.1 with every dependency on its latest major, behaviour unchanged.

**Architecture:** In-place upgrade. Pin SDK with fvm, bump pubspec, regenerate codegen, fix compile errors per library migration guide, raise iOS/macOS minimums.

**Tech Stack:** Flutter 3.50.1 (fvm), Riverpod 3 + riverpod_generator 4, Freezed 3, json_serializable, Flame 1.38, Firebase (latest), google_generative_ai (latest 0.x, kept until step 3).

**Spec:** `docs/superpowers/specs/2026-12-04-flutter-upgrade-design.md`

## Global Constraints
- Flutter 3.50.1 via `.fvmrc`; Dart SDK constraint `^3.14.0`. All commands through `fvm flutter` / `fvm dart`.
- iOS deployment target 15.0 (Podfile + pbxproj, all configs); macOS 14.0 (Podfile + pbxproj).
- No gameplay/AI/visual behaviour changes.

## Review Focus
- Riverpod 3 auto-dispose default: providers that held state across screens (`gameStateProvider`, services) must stay alive — keep `@Riverpod(keepAlive: true)` where state must survive navigation.
- Riverpod 3 `Notifier` state access after dispose / `ref.mounted` — async game-state methods that set `state` after awaits must not throw.
- Freezed 3 requires `abstract`/`sealed` classes; generated `copyWith`/`toJson` must still round-trip saved games (`GameSatateData.fromJson(toJson())`).
- Firestore save/load still compiles with new `cloud_firestore` API (no behaviour test possible without login).
- macOS build: sandbox entitlements unchanged in this step (network client is added in step 3/AI work, not here) — note it, don't fix.

---

### Task 1: Toolchain and dependency bump
**Files:** `.fvmrc`, `pubspec.yaml`, `pubspec.lock`, `analysis_options.yaml`
- [ ] `fvm use 3.50.1 --force`; set `environment.sdk: ^3.14.0`.
- [ ] `fvm flutter pub upgrade --major-versions`; add missing direct dep `http` (used by `ip_location_service.dart`); move `riverpod_generator`, `riverpod_lint` to dev_dependencies.
- [ ] Verify: `fvm flutter pub get` resolves. Commit.

### Task 2: Codegen + library migrations
**Files:** `lib/data/*.dart` (16 `@freezed` files), the 7 `@riverpod` files, any Flame/Firebase/flutter API call sites the analyzer flags.
- [ ] Freezed 3: mark `@freezed` classes `abstract` (or `sealed` for unions).
- [ ] Riverpod 3: generated refs → `Ref`; `keepAlive: true` on game state and services; `StateNotifier`/legacy imports → `flutter_riverpod/legacy.dart` only if needed.
- [ ] `fvm dart run build_runner build --delete-conflicting-outputs` succeeds.
- [ ] Fix remaining analyzer errors (deprecated APIs like `withOpacity` → `withValues`, `WillPopScope` → `PopScope`, Flame API changes).
- [ ] Test: `test/game_state_data_roundtrip_test.dart` — build `mockGame` data (`lib/test/test_game.dart`), assert `GameSatateData.fromJson(jsonDecode(jsonEncode(data.toJson()))) == data`. Replace the stale default `test/widget_test.dart`.
- [ ] Verify: `fvm flutter analyze` → no errors; `fvm flutter test` → pass. Commit.

### Task 3: Platform minimums and builds
**Files:** `ios/Podfile`, `ios/Runner.xcodeproj/project.pbxproj`, `macos/Podfile`, `macos/Runner.xcodeproj/project.pbxproj`
- [ ] iOS 15.0, macOS 14.0 everywhere; `pod repo update` / reinstall pods.
- [ ] Verify: `fvm flutter build ios --simulator --debug` and `fvm flutter build macos --debug` succeed; launch macOS app, reach menu screen. Commit.
