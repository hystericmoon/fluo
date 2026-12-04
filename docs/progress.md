# Fluo Progress & Status

Last updated: 2026-12-04 (build `0.1.0+3`, shelved on `main`)

## Completed Milestones
- **Core App (Sessions 1–9)**: Scaffold, 6 core screens, SQLite v3 (`albums`, `shots`, `pins`, `sessions`, `settings`), Android `ScreenshotWatchService` + share intake, Triage flow, non-destructive vector Editor (crop, pen, arrow, box, severity pins, opaque redactions), Exporters (Claude pack ZIP, PDF, long stitched image, share images), Motion kit, WCAG AA accessibility & TalkBack actions, 5 accent themes, and Play in-app update settings.
- **Release Checks (Session 10)**: App ID set to `app.haho.fluo`, no `INTERNET` permission in release builds, OFL font licences and privacy statement bundled, sideloaded distribution chosen (no store release planned).
- **macOS Desktop (Session 11 + Desktop UI)**: Sandboxed `MacCaptureSource`, folder picker with security-scoped bookmarks, drag-and-drop import, wide desktop layout (`>= 900px` sidebar + grid/flow + inspector), desktop editor, multi-select/move/export, two-column Export & Settings, and unsigned DMG packaging (`tool/make_dmg.sh`; notarised DMG dropped).

## Open Hardware / Manual Checks (When Resuming)
- **Android**: Verify lag/smoothness on release build `0.1.0+3`, Triage keyboard staying up across cards, Settings/Album options menu, swiping app out of recents, real screenshot gesture, and manual TalkBack script (`docs/accessibility.md`).
- **macOS**: Verify folder picker bookmark persistence across app restart, real sandboxed drag-and-drop, and clicking through Desktop Triage/Editor/Export/Move/Menu bar in a live window.
- **Other notes**: `test/mac_folder_test.dart` "unreadable default folder" expects unprivileged user permissions (fails if run as root). `AGENTS.md` holds architecture rules and commands.
