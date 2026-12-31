# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [2e1d83c] - 2026-12-31 15:00:00 IST

- **Progression**: `df94b60` --> `7a6ab2d` --> `2e1d83c`
- **Old Commit Hash**: `df94b60`
- **New Commit Hash**: `2e1d83c`
- **Timestamp (IST)**: `2026-12-31 15:00:00 IST`
- **Commit Message**: `feat(ui): add modern welcome page with intro and auth CTAs`

### Progression Summary
Added WelcomeScreen with Checkiva branding, a Royal Indigo to Peacock Teal hero introduction card, and three feature highlights (Accurate Verification, Offline-First SQLite, High-Speed C++ API).
Added Get Started, Login, and Create Account buttons with responsive layout and placeholder auth bottom sheets until authentication is implemented.
Updated SplashScreen to navigate smoothly into WelcomeScreen and updated widget_test.dart to cover the Splash -> Welcome -> Home flow.

### Keylogger Report
Log files exist in setup/keylogger/Windows/logs/; their contents were not read and were not staged or committed.

---

## [df94b60] - 2026-12-31 14:58:00 IST

- **Progression**: `5070bf7` --> `0e8ffda` --> `df94b60`
- **Old Commit Hash**: `5070bf7`
- **New Commit Hash**: `df94b60`
- **Timestamp (IST)**: `2026-12-31 14:58:00 IST`
- **Commit Message**: `feat(ui): add animated checkiva splash screen with smooth transition`

### Progression Summary
Added SplashScreen with a Royal Indigo to Deep Night Indigo gradient, breathing Peacock Teal/Saffron Gold radial glow, staggered logo scale-in, wordmark slide-up, tagline fade-in, and saffron-gold progress bar.
Wired SplashScreen as the initial route in frontend/lib/app.dart with a smooth FadeTransition + SlideTransition into HomeScreen.
Updated frontend/test/widget_test.dart to verify splash branding and post-duration navigation to HomeScreen.

### Keylogger Report
Log files exist in setup/keylogger/Windows/logs/; their contents were not read and were not staged or committed.

---

## [5070bf7] - 2026-12-31 14:51:00 IST

- **Progression**: `d64036b` --> `1325332` --> `5070bf7`
- **Old Commit Hash**: `d64036b`
- **New Commit Hash**: `5070bf7`
- **Timestamp (IST)**: `2026-12-31 14:51:00 IST`
- **Commit Message**: `feat(brand): add checkiva logo, indian-inspired palette, typography, and app branding`

### Progression Summary
Added the unique Checkiva logo in SVG (assets/icons/checkiva_logo.svg), generated app icon JPG (assets/icons/checkiva_logo.jpg), and reusable Flutter vector widgets (CheckivaLogo and CheckivaBrandHeader).
Defined a professional Indian-inspired color palette in app_colors.dart (Peacock Teal, Saffron Gold, Royal Indigo, Warm Ivory, Sandstone, Deep Night Indigo, Tulsi Green, Kumkum Crimson, Haldi Amber, Lotus Blue).
Added a cohesive Material 3 typography scale in app_typography.dart and wired both light and dark themes in app_theme.dart.
Applied consistent branding across home_screen.dart, updated widget_test.dart, and documented guidelines in assets/BRANDING.md.

### Keylogger Report
Log files exist in setup/keylogger/Windows/logs/; their contents were not read and were not staged or committed.

---

## [d64036b] - 2026-12-31 14:37:00 IST

- **Progression**: `5488037` --> `bc671f6` --> `d64036b`
- **Old Commit Hash**: `5488037`
- **New Commit Hash**: `d64036b`
- **Timestamp (IST)**: `2026-12-31 14:37:00 IST`
- **Commit Message**: `feat(setup): scaffold checkiva flutter frontend, c++ backend, database, and assets`

### Progression Summary
Created the Checkiva project layout with frontend/, backend/, database/, assets/images/, assets/icons/, and root/backend Makefiles plus CMakeLists.txt and vcpkg.json.
Configured Flutter frontend dependencies for REST API (http), JSON (json_annotation, json_serializable, build_runner), SQLite (sqflite, sqflite_common_ffi, path), and state (provider).
Built the C++17 backend with REST routes (/api/health, /api/items, /api/items/:id), SQLite/JSON adapters (USE_SQLITE3, USE_NLOHMANN_JSON, USE_HTTPLIB), and zero-dependency fallback verification.
Compiled cleanly with MSYS2 g++ 16.2.0 (-std=c++17 -Wall -Wextra -Wpedantic); all 7 backend tests and --self-test passed.

### Keylogger Report
Log files exist in setup/keylogger/Windows/logs/; their contents were not read and were not staged or committed.
Ignored backend/build/ binaries in .gitignore so compiled executables are not pushed to GitHub.

---

## [5488037] - 2026-12-31 12:55:00 IST

- **Progression**: `a95a8d8` --> `5488037`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `5488037`
- **Timestamp (IST)**: `2026-12-31 12:55:00 IST`
- **Commit Message**: `commit`

### Progression Summary
Completed Step 1 read-only template audit across Source-Code/, apk/, assets/, and setup/.
Verified git (2.56.1.windows.2), origin remote, and agent wiring files; noted flutter, python, adb, and opencode CLI are currently unavailable in this environment.
Flagged missing setup/keylogger/Windows/logs/.gitkeep and unresolved merge conflict markers in setup/AGENTS.md and setup/COMMIT_COMMAND.md.
No application source files were modified during this audit step.

### Keylogger Report
Log files exist in setup/keylogger/Windows/logs/ (2026-12-31__11-49-10.log, 2026-12-31__12-01-02.log, and 2026-12-31__12-45-35.log).
Their contents were not read and were not staged or committed to avoid exposing local keystrokes.
Commit 5488037 added an empty placeholder entry for 2026-12-31__11-49-10.log prior to this audit.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
