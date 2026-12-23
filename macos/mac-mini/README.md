# Mac mini desktop

[OmniWM v0.9.6](https://github.com/OmniNull/OmniWM/releases/tag/v0.9.6) is the baseline for the window manager and the bundled OmniShell desktop interface. OmniWM handles Dwindle tiling, workspace navigation, window rules, and shortcuts. The user-owned `magi` profile uses Everforest Dark Hard and takes its design cues from MAGI.

## Accepted desktop

- **Menu Anywhere** opens with `⌘⌥M`. OmniWM's default `⌃⌥M` also works.
- The full-width bar is 30 pt high. Its 24 pt clock, workspace and status containers sit 16 pt below the screen top. Tiled windows begin 72 pt from the top, leaving 32 pt below the containers. Side and bottom gaps are 32 pt, and inner gaps are 16 pt.
- The three containers share opaque Everforest BG2 (`#374145`). Clock text and status icons use `#D3C6AA`. The active workspace marker and focus border use `#A7C080`. The focus border draws above the window.

## Control Centre

Click the sliders icon in the status group or press `⌘⌃M`. This keeps MAGI's M key and preserves `⌘⌥M` for Menu Anywhere. The Wi-Fi and volume icons still open their individual popouts.

The panel uses the local macOS account picture, shows Wi-Fi and Bluetooth state, and provides volume, mute, Now Playing controls, and a System Settings shortcut. The network tiles open details. OmniWM needs Location access to show network names and scan or join Wi-Fi networks, and Bluetooth access to list paired devices. Click a paired device to connect or disconnect. Use System Settings for radio power and Focus/Do Not Disturb.

The initial Control Centre is visually accepted. Playback controls still await validation with an active media session.

## Calendar

Click the time/date container to toggle the calendar below the clock. The grid starts on Monday and highlights today in green. Use the arrows to browse months, **Today** to return to the current month, and **Calendar** to open the macOS app. The popout uses the local date and does not access calendar accounts or events.

## Configuration

Paths are relative to `omniwm/.config/omniwm/`.

| Path | Purpose |
| --- | --- |
| `settings.luau` | Dwindle, four numbered workspaces, gaps, focus border, animations, and bar settings |
| `init.luau` | Global shortcuts and Dwindle split rotation |
| `shell/shell.luau` | Selects the `magi` profile and applies its bar height and vertical offset |
| `shell/magi/shell.luau` | Bar placement, widget options, and the Control Centre anchor |
| `shell/magi/lib/look.luau` | Shared styling for widgets and popout controls |
| `shell/magi/lib/tokens.luau` | Shared geometry, spacing, typography, and semantic colors |
| `shell/magi/themes/everforest-hard.luau` | Everforest Dark Hard palette for both appearance modes |
| `shell/magi/widgets/status/init.luau` | Shared status container and its three popout buttons |
| `shell/magi/widgets/control-centre/init.luau` | Control Centre popout using bundled providers and native commands |
| `shell/magi/widgets/clock/init.luau` | Time/date container and local monthly calendar |

## Setup

Install the baseline OmniWM release, then preview and apply selective Stow integration from the repository root.

```sh
stow --simulate --verbose --no-folding --dir=macos/mac-mini --target="$HOME" omniwm
stow --no-folding --dir=macos/mac-mini --target="$HOME" omniwm
```

The package files link into `~/.config/omniwm` individually so OmniWM can manage its own default shell, generated definitions, and state. If an existing file conflicts, inspect and compare it before applying Stow. The Settings GUI can expand the concise settings file, so check the diff and link after using it.

Enable native startup in **OmniWM → Settings → General → Startup → Start at Login**. macOS manages the registration in **System Settings → General → Login Items & Extensions**.

## Development checks

Use the API definitions and bundled widget source from the installed stable release. While OmniWM is running, check the profile, widget status, and effective geometry.

OmniWM 0.9.5 removed `omniwm.l10n`. Use plain English for custom widget labels and retain state-dependent help from the bundled Wi-Fi helper.

```sh
omniwmctl ping
omniwmctl query shell-widgets --format json
omniwmctl query displays --format json
```

For interaction changes, check the workspace marker, open Wi-Fi and volume independently, and verify volume adjustment. Open Control Centre from the status group and with `⌘⌃M`, check its network pages, and click outside to dismiss it. Use a Stow dry run to check link ownership before changing the package layout.

For calendar changes, check navigation across December and January, February in leap and common years, the **Today** action, and opening the native Calendar app.
