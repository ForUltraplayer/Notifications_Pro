<!-- @file README.en.md -->

[한국어](README.md) | English

<div align="center">
  <img src="src/NotificationsPro.Package/Images/Square150x150Logo.png" alt="Notifications Pro logo" width="120" />

  # Notifications Pro KR-Mnyang

  **A tray app that gathers Windows notifications into an overlay and replaces each app's notification sound with your own WAV files**

  [![Platform](https://img.shields.io/badge/Platform-Windows_10%20%7C%2011-blue.svg)](#installation)
  [![Framework](https://img.shields.io/badge/Framework-.NET_10%20%7C%20WPF-purple.svg)](#build-and-test)
  [![Language](https://img.shields.io/badge/UI-한국어%20%7C%20English-0f766e.svg)](#korean--english-ui)
  [![License](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
</div>

---

A modified fork of [Notifications Pro](https://github.com/lwytch/Notifications-Pro) (Liam Wytcherley, GPL-3.0-or-later) `v1.1.10.37`. The original overlay, filter, theme and narration features are kept as they are. On top of them this fork adds **per-app notification sounds, a Korean UI, start at logon, and overlay controls**.

> The original English README of Notifications Pro is preserved unchanged in [README.upstream.md](README.upstream.md). This modified version is not made or endorsed by the original author.

## Contents

- [What this fork adds or changes](#what-this-fork-adds-or-changes)
- [Features inherited from the original](#features-inherited-from-the-original)
- [Installation](#installation)
- [First-time setup](#first-time-setup)
- [Overlay controls](#overlay-controls)
- [Known limitations](#known-limitations)
- [Privacy and stored files](#privacy-and-stored-files)
- [Build and test](#build-and-test)
- [Documentation](#documentation)
- [License, notices and disclaimer](#license-notices-and-disclaimer)

---

## What this fork adds or changes

### Per-app WAV sounds

- **Sound library.** Import WAV files (copied into a managed folder) or register a local folder on this PC by reference. Every file is checked with the actual playback engine, and its state (usable, missing, unsupported) and length are shown. Preview and stop are available.
- **Default rule and per-app rules.** For each app choose one of `inherit default / mute this app / this app's own list`. A list can hold several files in any order.
- **Playback mode.** Choose `single` (first file), `random` (optionally never the same file twice in a row) or `sequential` (cycles through the list in order).
- **Playback coordination.** Only one sound plays at a time, and sounds never overlap narration or previews. Per-app minimum interval, queue size, queue wait time, and wait/skip on overflow are configurable.
- **Playback basis.** Choose between `on-screen basis` (only notifications shown on the overlay) and `policy basis` (any notification that passes the filters, even beyond the visible limit).
- **Tray menu.** Adds `Stop playback` and `Preview default sound`.

### Korean / English UI

- The whole settings window, overlay, tray menu, dialogs, status text and accessibility names are available in Korean and English.
- Choose `한국어 / English / OS default` on the `System` tab; it applies immediately. A fresh install follows the Windows display language.
- App names, profile names, file names and notification text are not translated.

### Overlay controls

- **Double-click a card to open the app** (off by default). Opens the app that sent the notification or brings it to the front. `Open app` in the card's right-click menu is always available regardless of this setting.
- **Close the card after opening the app** (on by default).
- **Lock overlay position** (off by default). Dragging no longer moves or resizes the overlay. Unlike click-through mode, click, double-click, right-click and scrolling keep working.
- **Remember position.** The dragged position is saved when the drag ends and when Windows shuts down. In the original, the position went back to the default spot after a restart.

### Resident app and start at logon

- **Start when signing in to Windows.** Registered as a Task Scheduler task (`NotificationsProKR-Mnyang-Logon`); no administrator rights needed. The `System` tab shows its state (registered, disabled, not registered, blocked by policy, check failed). A task the user turned off in Windows is never re-enabled by another route.
- **Start in tray** (on by default). The settings window opens only on first run.
- **Abnormal exit notice.** If the previous run did not end normally, the next start says so. There is no automatic restart.
- **Single instance.** Launching a second time opens the settings window of the running app. Command-line arguments are passed to the running app.

### Reception reliability

- **Runs unpackaged.** Works as a plain executable (not MSIX). Because Windows blocks event subscription in this environment, notifications are read by polling every second.
- **Retry.** A notification whose content could not be read on the first poll is retried up to 3 times.
- **Permission revocation detection.** If notification access is turned off, the app shows that state instead of mistaking it for "no new notifications".
- **App ID distinction.** Apps are told apart by their Windows app ID (AUMID). If several IDs appear under one name, you can choose which one a rule applies to.

### Guidance for the original notification sound

- The `Apps` tab explains, per app type (Windows notification app, Discord, KakaoTalk, unknown), where to turn the original sound off, and has a button that opens the Windows notification settings.
- After turning it off yourself you can mark it `Confirmed by user`. This is a note left by the user, not something the app verified.

### Settings and data

- **Import original settings.** `Import from original app` on the `Profiles` tab copies the original's settings, themes, profiles and assets. The original files are not changed, and the existing fork settings are backed up first.
- **Safe save.** Settings are written to a temporary file first and then swapped in. A corrupt settings file is preserved before being overwritten, and settings written by a newer version are opened read-only.
- **Save failure indicator.** If saving fails, a warning is shown instead of `Saved`.
- **Values local to this PC.** Language, external sound folders, original-sound confirmation records and start in tray do not travel to other PCs through profiles or export.

### Install side by side with the original

The executable, data folder, app ID and single-instance name differ from the original, so this fork can be installed on the same PC as the original Notifications Pro. If both run, however, two overlays appear.

### Labs (beta)

The settings window's `Labs` tab collects unfinished features. All are off by default, and the tab carries a warning banner and a beta badge.

- **KakaoTalk message popup detection.** KakaoTalk for PC does not send Windows notifications; it shows its own popups, so the normal method cannot receive them. This feature detects the moment a KakaoTalk popup window appears and plays the sound set for "KakaoTalk" on the Apps tab. Because KakaoTalk shows its own popup, no overlay card is created by default; turning on `Also show an overlay card` adds a "New KakaoTalk message" card. KakaoTalk's files and settings are not touched.
- **Limits.** The message content and sender cannot be read. If the chat window is in the foreground, KakaoTalk does not show a popup, so nothing is detected. It is based on KakaoTalk 26.8 and may stop working after an update, and other popups such as update notices may also be detected as messages. Turn off KakaoTalk's own notification sound in KakaoTalk's settings.

### Fixes to problems in the original

- Changing the global hotkey setting damaged the overlay window
- The undo history reversed order once it exceeded 50 entries
- An invalid display duration value made notifications disappear
- Settings tab contents were invisible to screen readers and UI Automation
- Choosing "None" as a per-app sound still played the default sound (now works correctly as `mute this app`)
- The executable had no icon (now uses the original logo)

The detailed step-by-step history is in [`docs/custom/CHANGELOG-fork.md`](docs/custom/CHANGELOG-fork.md) (Korean).

---

## Features inherited from the original

- **Overlay.** Always-on-top, transparent, borderless window; multiple monitors; edge snapping; width adjustment; full-screen backdrop mode; OBS fixed-size mode and chroma key.
- **Layout.** Stacked cards, single-line banner, replace mode, alignment, newest on top/bottom, visible count limit (overflow shows a count only).
- **Styling.** Theme presets and custom themes, fonts, colors, opacity, card background images, per-app icons and colors, highlight effects, density presets, dyslexia-friendly font (OpenDyslexic).
- **Behavior.** Display duration, persistent display, length-based automatic duration, animations, per-app grouping, deduplication, quiet hours, burst protection, pause expiry on hover.
- **Filters.** App mute, title/body-scoped keyword and regex rules (highlight, mute, narrate), focus mode, presentation mode. Automatic pauses from focus and presentation mode end when the app restarts; a pause you set yourself stays on.
- **Accessibility.** Built-in narration (Windows voices), per-app read aloud, Voice Access labels, honors reduced motion, high contrast and text size, keyboard navigation.
- **Other.** Profiles and export/import, automatic day/night theme switching, session archive (off by default, RAM only), global hotkeys, undo/redo, command-line arguments.

See [README.upstream.md](README.upstream.md) for details on each feature.

---

## Installation

### Requirements

- Windows 10 or 11 (x64)
- [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0) (the .NET 10 SDK to build)

Install from a ZIP downloaded from [Releases](https://github.com/ForUltraplayer/Notifications_Pro_mnyang/releases), or build and install from the repository. No administrator rights are needed.

> **The .NET 10 Desktop Runtime is required from `v1.1.10.37-kr-mnyang.2` on.** The previous release, `v1.1.10.37-kr-mnyang.1`, used .NET 8, so install the .NET 10 Desktop Runtime (x64) before you update. Without it, the install script stops and changes nothing.

### Install from the release ZIP

1. Download `NotificationsProKR-Mnyang-<release version>-win-x64.zip` from the release and extract it into a new folder.
2. Run `INSTALL.cmd`. The bundled `scripts\custom\install.ps1` installs the app the same way as `Build and install` below.
3. Detailed instructions are in `README-INSTALL-ko.md` inside the ZIP (Korean).

The `-source.zip` in the same release is the source of the same commit as the executable (GPL corresponding source), and `SHA256SUMS.txt` holds the checksums of both ZIPs. The release is not code-signed.

### Build and install

```powershell
pwsh -File scripts\custom\publish.ps1
pwsh -File scripts\custom\install.ps1
```

- `publish.ps1` builds the executable into `dist\NotificationsProKR-Mnyang\`. License notices are included; user data is not.
- `install.ps1` installs into `%LocalAppData%\Programs\NotificationsProKR-Mnyang\` and creates the Start menu shortcut `Notifications Pro KR-Mnyang`. Running it again updates: it asks the running app to exit normally, overwrites the files and removes old ones. Settings and WAV files are kept.
- Launch from the Start menu. Both scripts can be previewed with `-WhatIf`.

### Uninstall

```powershell
pwsh -File scripts\custom\uninstall.ps1
```

Asks the app to exit normally, removes the logon task, then deletes the program folder and shortcut. Settings and WAV files are kept; add `-RemoveData` to delete them too after confirmation.

---

## First-time setup

### Windows notification settings (important)

This app reads the notifications Windows has received, so the Windows side must be set up correctly.

1. In **Settings > System > Notifications**, turn **off** `Allow notifications to play sounds`. This silences the Windows default sound for every app, so only your WAV files play.
2. In **Settings > System > Notifications > each app**, set:

| Item | Setting |
|---|---|
| Notifications (top) | **On** (nothing is received when off) |
| Show notifications in notification center | **On** (nothing is received when off) |
| Show notification banners | Off recommended (Windows popups do not overlap the overlay) |
| Play a sound when a notification arrives | Off |

Do not turn on global `Do not disturb`. Notifications then go silently to the notification center only, which can be confusing.

### App settings

1. **System tab**: choose the language and turn on `Start when signing in to Windows`.
2. **Sounds tab**: add WAV files with `Import files`, check them to add them to the default sound list, then confirm with `Preview default sound`.
3. **Apps tab**: to give an app a different sound or silence it, choose `this app's own list` or `mute this app` for that app. An app appears in the list only after it has sent one notification.
4. **Layout tab**: if needed, turn on `Double-click a card to open the app` and `Lock overlay position`.
5. **Labs tab** (optional): if you use KakaoTalk, turn on `KakaoTalk message popup detection`, receive one message, then set the sound for "KakaoTalk" on the Apps tab.

If the tray tooltip shows `WinRT (polling 1s)`, it is working. `Event: Failed COMException` is a normal indication caused by a Windows restriction.

The procedure for moving over from the older PowerShell notification script is in [`docs/custom/MIGRATION-ko.md`](docs/custom/MIGRATION-ko.md) (Korean).

---

## Overlay controls

| Action | Result |
|---|---|
| Click a card | Close the card |
| Double-click a card | Open that app (when the setting is on) |
| Right-click a card | Menu: close, open app, copy text, clear all, mute app, search, and more |
| Drag anywhere | Move (does not move when position lock is on) |
| Drag the left or right edge | Adjust width (when `Allow manual resizing` is on) |
| Hover | Pause the expiry timer of every card |

With `Click-through mode` on, all of the mouse actions above are blocked and clicks pass to the window below. To only fix the position, use `Lock overlay position`.

**Command-line arguments:** `--pause`, `--resume`, `--theme <name>`, `--send-test`, `--hide`, `--show`, `--quit`, `--start-minimized`. If the app is already running, they are passed to it.

---

## Known limitations

- **Cannot jump to a specific conversation.** Double-click only opens the app, because Windows does not expose notification click information to other programs. To go straight to the conversation, click the notification in the `Win+N` notification center.
- **ChatGPT and Codex appear as the same app.** They use the same app ID in Windows, so they share rules, confirmation records and open-app behavior.
- **KakaoTalk is not received by the default method.** It uses its own notification windows rather than Windows notifications. Turning on popup detection (beta) on the `Labs` tab tells you that a message arrived, and no more.
- **Discord's own sound** must be turned off in Discord's settings (Notifications > Sounds).
- **No automatic restart.** An abnormal exit is reported at the next start.
- **No backfill of notifications from before start.** A notification that appears and disappears between polls (1 second) can be missed.
- **Sounds for rapid notifications can be skipped** under some conditions: the same app's minimum interval (4 seconds on a fresh install) and deduplication (2 seconds). Both can be changed on the Sounds and Behavior tabs.
- **Not verified on other PCs.**

---

## Privacy and stored files

- Notification titles and bodies stay **in memory only** and are never written to files or logs or sent over the network (the same principle as the original). There are no network calls and no telemetry.
- The sound playback queue holds only the app name, app ID and time, never the body.
- Data is stored in `%AppData%\NotificationsProKR-Mnyang\`.

| Path | Contents |
|---|---|
| `settings.json` | Settings (includes app names and rules, no notification bodies) |
| `themes\`, `profiles\` | User themes and profiles |
| `sounds\`, `icons\`, `backgrounds\` | WAV files, icons and background images added by the user |
| `run-state.json` | Marker for abnormal-exit detection (start time and version only) |

The repository and release files contain no user WAV files, settings or notification text. Rights to WAV files such as character voices are separate from this software's license.

---

## Build and test

```powershell
dotnet build src/NotificationsPro/NotificationsPro.csproj
dotnet test tests/NotificationsPro.Tests/NotificationsPro.Tests.csproj
```

Tests use only temporary folders, never the real `%AppData%`. If a development build (`bin\Debug`) is running, its output files are locked; close the app or build with `-p:OutDir=<another folder>\`.

### Building release files

```powershell
pwsh -File scripts\custom\package-release.ps1 -Distribution v1.1.10.37-kr-mnyang.2
```

- Packs the given commit (`-Ref`, default `HEAD`) with `git archive` into `-source.zip`, extracts that source into a temporary folder, runs the tests and `publish.ps1` there, then writes `-win-x64.zip` and `SHA256SUMS.txt` to `dist\release\<distribution>\`. The executable and the source come from the same commit, and uncommitted changes are not included.
- `-win-x64.zip` contains the publish output, the install and uninstall scripts, `INSTALL.cmd`, `README-INSTALL-ko.md`, `MIGRATION-ko.md`, `BUILD-INFO.json` and per-file checksums. The templates for `INSTALL.cmd` and the install guide are in `scripts\custom\release\`.
- The distribution must have the form `v<csproj Version>-kr-mnyang.<number>`. If a tag with the same name already exists, it must point to the commit being packaged; otherwise the script stops. Add `-SkipTests` to skip the tests.
- It does not create a GitHub release or upload files. It only prints an example upload command at the end.

The project file and namespaces keep the original name (`NotificationsPro`) so that upstream changes are easy to cherry-pick. The original repository is the `upstream` remote.

---

## Documentation

- [`docs/custom/MIGRATION-ko.md`](docs/custom/MIGRATION-ko.md): install and migration guide with a verification checklist (Korean)
- [`docs/custom/CHANGELOG-fork.md`](docs/custom/CHANGELOG-fork.md): fork change history (Korean)
- [`docs/custom/README-fork.md`](docs/custom/README-fork.md): developer summary of the fork, build and scripts (Korean)
- [`docs/custom/NOTICE-fork.md`](docs/custom/NOTICE-fork.md): GPL modification notice
- `docs/custom/P0-…` to `P5-…`: per-phase implementation and verification reports (Korean)
- [README.upstream.md](README.upstream.md), [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): original documentation (English)

---

## License, notices and disclaimer

- **License:** GPL-3.0-or-later. The full text is in [`LICENSE`](LICENSE). This modified version is distributed under the same terms.
- **Original copyright:** Copyright (c) 2024-2026 Liam Wytcherley ([lwytch/Notifications-Pro](https://github.com/lwytch/Notifications-Pro)). Modified by ForUltraplayer, October to December 2026.
- **Third-party components:** [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) (OpenDyslexic font, SIL OFL 1.1).
- **Disclaimer:** This software is provided "as is", without warranty of any kind. It hooks into Windows UI Automation and the notification system, and the authors and contributors are not liable for any damage arising from its use.
