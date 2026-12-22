<p align="center">
  <img src="src/NotificationsPro.Package/Images/Square150x150Logo.png" alt="Notifications Pro KR-Mnyang" width="96" height="96">
</p>

<h1 align="center">Notifications Pro KR-Mnyang</h1>

<p align="center">
  <strong>Windows tray app that gathers notifications into an overlay and replaces each app's sound with your own WAV files</strong>
</p>

<p align="center">
  <a href="https://github.com/ForUltraplayer/Notifications_Pro/releases/latest"><img src="https://img.shields.io/github/v/release/ForUltraplayer/Notifications_Pro?label=Release&color=22c55e" alt="Latest Release"></a>
  <img src="https://img.shields.io/badge/Platform-Windows%2010%2F11%20x64-0078D4" alt="Windows 10/11 x64">
  <img src="https://img.shields.io/badge/Framework-.NET%2010%20%C2%B7%20WPF-512BD4" alt=".NET 10 · WPF">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0--or--later-blue" alt="GPL-3.0-or-later License"></a>
</p>

<p align="center">
  <a href="README.md">한국어</a> · English<br>
  <a href="#highlights">Highlights</a> ·
  <a href="#installation">Installation</a> ·
  <a href="#quick-start">Quick Start</a> ·
  <a href="#reference">Reference</a> ·
  <a href="#building-from-source">Build</a> ·
  <a href="#license">License</a>
</p>

---

A modified fork of [Notifications Pro](https://github.com/lwytch/Notifications-Pro) (Liam Wytcherley, GPL-3.0-or-later) `v1.1.10.37`. It preserves the original overlay, filter, theme, and narration features while adding **per-app WAV notification sounds, Korean/English UI, logon auto-start, and overlay controls**.

> [!NOTE]
> **Upstream notice**: The original English README of Notifications Pro is preserved unchanged in [README.upstream.md](README.upstream.md). This modified version is not made or endorsed by the original author.

> [!IMPORTANT]
> **Runtime requirement**: **The [.NET 10 Desktop Runtime (x64)](https://dotnet.microsoft.com/download/dotnet/10.0) is required starting with `v1.1.10.37-kr-mnyang.2`.** The previous release (`v1.1.10.37-kr-mnyang.1`) targeted .NET 8—install .NET 10 Desktop Runtime (x64) before updating (the install script stops without changes if it is missing).

## Highlights

- **Per-app WAV sounds & library**: Import WAV files or reference local folders, validate each file with the real playback engine, set `inherit default / mute this app / this app's own list`, play `single / random (no repeat) / sequential`, serialize playback against narration/previews, configure per-app minimum interval/queue, pick `on-screen` vs `policy` basis, and control playback from the tray (`Stop playback`, `Preview default sound`).
- **Full Korean / English UI**: Settings window, overlay, tray menu, dialogs, status text, and accessibility names switch live between `한국어 / English / OS default` on the `System` tab (fresh installs follow the Windows display language; app, profile, file, and notification text stay untouched).
- **Overlay controls & position memory**: Double-click a card to open the app (off by default; right-click `Open app` is always available), close the card after opening (on by default), lock overlay position while keeping clicks/scrolling (off by default), and persist dragged positions on drag end and Windows shutdown.
- **Unpackaged reception & logon auto-start**: Runs as a plain executable polling WinRT every second (up to 3 retries, permission revocation detection, AUMID distinction), registers a non-admin Task Scheduler logon task (`NotificationsProKR-Mnyang-Logon`), starts in the tray (on by default except first run), warns on abnormal exit (no auto-restart), and forwards CLI arguments in single-instance mode.
- **Safe settings, side-by-side install & Labs (beta)**: Atomic writes with corrupt-file backup, upstream settings import, separate exe/data/AUMID identity so it installs alongside upstream, manual original-sound mute guidance, and opt-in KakaoTalk 26.8 message popup detection (beta) under `Labs`.
- **6 upstream bug fixes + full feature inheritance**: Fixes hotkey overlay corruption, undo history reversal past 50 items, disappearing notifications on invalid duration, hidden UIA/screen-reader tab contents, per-app `None` playing the default sound, and missing `.exe` icon while retaining all upstream overlay, filter, theme, and narration features.

## Installation

Requires Windows 10 or 11 (x64) and the [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0) (no administrator rights needed).

### Install from the release ZIP

1. Download `NotificationsProKR-Mnyang-<release version>-win-x64.zip` from [GitHub Releases](https://github.com/ForUltraplayer/Notifications_Pro/releases/latest) and extract it to a new folder.
2. Run `INSTALL.cmd` (detailed Korean guide is bundled as `README-INSTALL-ko.md`).

The `-source.zip` asset in the same release contains the GPL corresponding source for the exact commit, and `SHA256SUMS.txt` provides checksums for both ZIPs. Releases are not code-signed.

### Install & uninstall from source

```powershell
# Publish and install (%LocalAppData%\Programs\NotificationsProKR-Mnyang\, Start menu shortcut; supports -WhatIf)
pwsh -File scripts\custom\publish.ps1
pwsh -File scripts\custom\install.ps1

# Uninstall (removes logon task and program folder; keeps settings & WAV files unless -RemoveData is passed)
pwsh -File scripts\custom\uninstall.ps1
```

Re-running `install.ps1` gracefully closes the running app, overwrites binaries, removes old files, and preserves your settings and WAV files.

## Quick Start

### 1. Windows notification settings (important)

1. In **Settings > System > Notifications**, turn **off** `Allow notifications to play sounds`.
2. In **Settings > System > Notifications > each app**, configure the options below and leave global `Do not disturb` off:

| Item | Setting |
|---|---|
| Notifications (top) | **On** (nothing is received when off) |
| Show notifications in notification center | **On** (nothing is received when off) |
| Show notification banners | Off recommended (prevents overlap with the overlay) |
| Play a sound when a notification arrives | Off |

### 2. First-time app setup

1. **System tab**: choose your language and enable `Start when signing in to Windows`.
2. **Sounds tab**: add WAV files with `Import files`, check them for the default list, and verify with `Preview default sound`.
3. **Apps tab**: after an app sends one notification, pick `this app's own list` or `mute this app` if you want a custom rule.
4. **Layout tab**: optionally turn on `Double-click a card to open the app` and `Lock overlay position`.
5. **Labs tab (optional)**: for KakaoTalk, enable `KakaoTalk message popup detection`, receive one message, and assign a sound for "KakaoTalk" on the Apps tab.

The tray tooltip displaying `WinRT (polling 1s)` is normal; `Event: Failed COMException` is expected due to Windows restrictions. Moving over from the older PowerShell script is documented in [`docs/custom/MIGRATION-ko.md`](docs/custom/MIGRATION-ko.md) (Korean).

## Reference

<details>
<summary><strong>Overlay controls &amp; CLI arguments</strong></summary>

| Action | Result |
|---|---|
| Click a card | Close the card |
| Double-click a card | Open that app (when enabled) |
| Right-click a card | Menu: close, open app, copy text, clear all, mute app, search, and more |
| Drag anywhere | Move (disabled when `Lock overlay position` is on) |
| Drag left or right edge | Adjust width (when `Allow manual resizing` is on) |
| Hover | Pause the expiry timer of every card |

Turning on `Click-through mode` disables all mouse interactions above and passes clicks through to the window below. Use `Lock overlay position` if you only want to freeze placement.

- **CLI arguments**: `--pause`, `--resume`, `--theme <name>`, `--send-test`, `--hide`, `--show`, `--quit`, `--start-minimized` (forwarded to the already running instance).

</details>

<details>
<summary><strong>Fork details, Labs (beta) &amp; inherited features</strong></summary>

- **Sound library & playback basis**: Import WAV copies or reference local folders; every file is validated for usability and duration. Choose `on-screen basis` (visible overlay notifications only) or `policy basis` (any filter-passing notification even beyond visible count).
- **Original sound mute guidance**: The `Apps` tab guides where to disable built-in sounds by app type (Windows notification app, Discord, KakaoTalk, unknown) with a shortcut to Windows notification settings. `Confirmed by user` records a manual user note rather than automated verification.
- **Settings safety**: `Import from original app` on the `Profiles` tab copies upstream settings/themes/profiles/assets without modifying upstream files and backs up fork settings first. Settings written by a newer version open read-only, and save failures show a warning. Language, external sound folders, original-sound confirmations, and start-in-tray stay local to this PC and are excluded from profile export.
- **Labs (beta) — KakaoTalk message popup detection**: Detects KakaoTalk PC popup windows (since it bypasses Windows notifications) and plays the sound configured for "KakaoTalk". No overlay card is created by default (`Also show an overlay card` adds a "New KakaoTalk message" card). KakaoTalk files and settings are untouched; mute KakaoTalk's own sound inside KakaoTalk. Message text and sender cannot be read, focused chat windows suppress popups, and detection targets KakaoTalk 26.8 (updates may break it or trigger on other popups like update notices).
- **Inherited from upstream**: Always-on-top transparent overlay (multi-monitor, edge snapping, resize, full-screen backdrop, OBS fixed size & chroma key), layouts (stacked, single-line banner, replace, alignment, visible limit), styling (themes, fonts, card backgrounds, icons/colors, highlights, density, OpenDyslexic), behavior (duration, grouping, dedup, quiet hours, burst protection, pause on hover), filters (mute, keyword/regex, focus/presentation modes), accessibility (Windows narration, Voice Access, reduced motion/high contrast/text scaling, keyboard nav), profiles, day/night theme switching, RAM-only session archive, global hotkeys, undo/redo, and CLI flags.
- Step-by-step fork history: [`docs/custom/CHANGELOG-fork.md`](docs/custom/CHANGELOG-fork.md) (Korean). Full upstream reference: [README.upstream.md](README.upstream.md).

</details>

<details>
<summary><strong>Known limitations</strong></summary>

- **Cannot jump to a specific conversation.** Double-click only opens the app because Windows does not expose notification activation payloads (click the notification in `Win+N` instead).
- **ChatGPT and Codex appear as the same app** because they share a Windows AUMID.
- **KakaoTalk is not received by the default method.** `Labs` popup detection (beta) only signals that a message arrived.
- **Discord's own sound** must be disabled in Discord settings (Notifications > Sounds).
- **No automatic restart.** Abnormal exits are only reported at the next launch.
- **No backfill before start.** Notifications appearing and disappearing within the 1-second poll interval can be missed.
- **Rapid-notification suppression**: default per-app minimum interval (4 s) and deduplication (2 s) can be adjusted on the Sounds and Behavior tabs.
- **Not verified on other PCs.**

</details>

<details>
<summary><strong>Privacy &amp; stored files</strong></summary>

Notification titles and bodies stay **in memory only**—never written to files or logs or sent over the network (no network calls, no telemetry). The playback queue holds only app name, app ID, and timestamp.

Data directory: `%AppData%\NotificationsProKR-Mnyang\`

| Path | Contents |
|---|---|
| `settings.json` | Settings (app names and rules; no notification bodies) |
| `themes\`, `profiles\` | User themes and profiles |
| `sounds\`, `icons\`, `backgrounds\` | User-added WAV files, icons, and background images |
| `run-state.json` | Marker for abnormal-exit detection (start time and version only) |

The repository and release archives contain no user WAV files, settings, or notification text. Rights to WAV files (such as character voices) are separate from this software's license.

</details>

<details>
<summary><strong>Documentation</strong></summary>

- [`docs/custom/MIGRATION-ko.md`](docs/custom/MIGRATION-ko.md): install and migration guide with checklist (Korean)
- [`docs/custom/CHANGELOG-fork.md`](docs/custom/CHANGELOG-fork.md): fork change history (Korean)
- [`docs/custom/README-fork.md`](docs/custom/README-fork.md): developer summary, build, and scripts (Korean)
- [`docs/custom/NOTICE-fork.md`](docs/custom/NOTICE-fork.md): GPL modification notice
- `docs/custom/P0-…` to `P5-…`: per-phase implementation and verification reports (Korean)
- [README.upstream.md](README.upstream.md), [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): upstream documentation (English)

</details>

## Building from Source

Requires the .NET 10 SDK. Tests use temporary folders only (never `%AppData%`). If a running debug build locks output files, close it or pass `-p:OutDir=<other-folder>\`.

```powershell
# Build and test
dotnet build src/NotificationsPro/NotificationsPro.csproj
dotnet test tests/NotificationsPro.Tests/NotificationsPro.Tests.csproj

# Package release artifacts into dist\release\<id>\ (-source.zip, -win-x64.zip, SHA256SUMS.txt)
pwsh -File scripts\custom\package-release.ps1 -Distribution v1.1.10.37-kr-mnyang.2
```

`package-release.ps1` packs the specified commit (`-Ref`, default `HEAD`) via `git archive` and runs tests plus `publish.ps1` in a temp directory (supports `-SkipTests`). The distribution ID must match `v<csproj Version>-kr-mnyang.<number>`. It does not create or upload a GitHub release automatically—it only prints the upload command example. Project files and namespaces keep `NotificationsPro` to simplify cherry-picking from the `upstream` remote.

## License

- **License**: GPL-3.0-or-later ([`LICENSE`](LICENSE)). This modified version is distributed under the same terms.
- **Original copyright**: Copyright (c) 2024-2026 Liam Wytcherley ([lwytch/Notifications-Pro](https://github.com/lwytch/Notifications-Pro)). Modified by ForUltraplayer, October to December 2026 ([`docs/custom/NOTICE-fork.md`](docs/custom/NOTICE-fork.md)).
- **Third-party components**: [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) (OpenDyslexic font, SIL OFL 1.1).
- **Disclaimer**: This software is provided "as is", without warranty of any kind. It hooks into Windows UI Automation and the notification system, and the authors and contributors are not liable for any damage arising from its use.
