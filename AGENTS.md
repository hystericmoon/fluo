# Fluo

Local-only Flutter screenshot review app (Android & macOS). Capture screenshots into a review session, triage (Keep / Discard / name), crop, annotate, organise into albums, and export (Claude pack ZIP, PDF, long stitched image, or share images).

## Architecture & Rules
- **UI**: `shadcn_flutter` (`^0.0.55`, New York style, standalone). Tokens in `lib/theme/tokens.dart` mirror `refs/mocks/`.
- **Theme**: Default neon lime `#C8FF3D` on dark, plus 4 accent themes stored in SQLite (`AppSettings`). Always read accent via `context.accent` (`lib/theme/accent.dart`); never hard-code lime (`test/no_hardcoded_accent_test.dart` enforces this). Logo and exports stay lime.
- **Fonts**: Bundled variable fonts (`Lexend`, `Inter` in `assets/fonts/`) with `FontVariation('wght', n)` — no network needed.
- **Storage**: SQLite via `sqlite3` (hand-written SQL, append-only migrations in `lib/data/db.dart`). Write-once originals in `<app docs>/fluo/originals/`. All DB reads/writes go through `FluoRepo` (`lib/data/repository.dart`).
- **Capture**:
  - Android: Kotlin `ScreenshotWatchService` watches MediaStore and copies shots into a private inbox; `CaptureController` drains and acks them. Also supports Android image share intake (`ShareIntake.kt`).
  - macOS: `MacCaptureSource` (`lib/capture/mac_capture_source.dart`) watches the macOS screenshot folder (default `~/Desktop/` or user-picked via security-scoped bookmark in `FolderChannel.swift`). Sandboxed; supports drag-and-drop (`desktop_drop`).
- **Desktop Layout (`lib/desktop/`)**: Enabled on macOS via `FluoApp(desktop:)` for windows `>= 900` wide (sidebar, grid/flow, inspector, multi-select, native menu commands, keyboard shortcuts gated by `typingInTextField()`).
- **Editor & Exports**: Non-destructive vector marks in normalised `0..1` coordinates, rendered by one shared painter (`lib/edit/render.dart`) for both canvas and `renderShotPng` (`lib/export/render_shot.dart`). Redactions are opaque black on top of all marks. Originals are excluded from exports by default.
- **Accessibility & Motion**: Respect `reducedMotion(context)`. Every gesture has a non-gesture alternative (`docs/accessibility.md`). Put TalkBack actions on controls (`Pressable.actions`) and use `explicitChildNodes: true` on control containers. Use `QuickPanGestureRecognizer` for canvas drags inside scroll views.
- **Updates**: Google Play in-app updates (`in_app_update`) only — no `INTERNET` permission. Sideloaded and desktop builds hide update controls (`AppSettings.updatesUnsupported`).

## Commands
Use `Makefile` shortcuts (`make check`, `make mac`, `make apk`, `make dmg`, `make clean`) or run directly:
- `flutter pub get`
- `flutter analyze`
- `flutter test`
- `flutter build apk --debug`
- `flutter build macos --debug` / `tool/make_dmg.sh`
- Kotlin tests: `cd android && ./gradlew :app:testDebugUnitTest` (requires `ANDROID_HOME`)

## Docs & References
- `PROGRESS.md` — local active status & hand-off notes (not committed)
- `docs/spec.md` — v1 scope, non-goals, accessibility floor
- `docs/plan.md` — original build phases
- `docs/progress.md` — project milestone status & open hardware checks
- `docs/accessibility.md` — automated checks & gesture alternatives
- `docs/release.md` — sideload / Play / macOS signing notes
- `docs/privacy.md` — local-only privacy statement
- `refs/mocks/` — design source of truth (`canvas.json` + HTML mocks)
