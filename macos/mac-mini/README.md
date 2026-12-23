# Mac mini desktop

[OmniWM v0.9.6](https://github.com/OmniNull/OmniWM/releases/tag/v0.9.6) is the baseline for the window manager and the bundled OmniShell desktop interface. OmniWM handles Dwindle tiling, workspace navigation, window rules, and shortcuts. The user-owned `magi` profile uses Everforest Dark Hard and takes its design cues from MAGI.

## Accepted desktop

- **Menu Anywhere** opens with `⌘⌥M`. OmniWM's default `⌃⌥M` also works.
- The full-width bar is 30 pt high. Its 24 pt clock, workspace and status containers sit 16 pt below the screen top. Tiled windows begin 72 pt from the top, leaving 32 pt below the containers. Side and bottom gaps are 32 pt, and inner gaps are 16 pt.
- The three containers share opaque Everforest BG2 (`#374145`). Clock text and status icons use `#D3C6AA`. The active workspace marker and focus border use `#A7C080`. The focus border draws above the window.

## Configuration

Paths are relative to `omniwm/.config/omniwm/`.

| Path | Purpose |
| --- | --- |
| `settings.luau` | Dwindle, four numbered workspaces, gaps, focus border, animations, and bar settings |
| `init.luau` | Global shortcuts and Dwindle split rotation |
| `shell/shell.luau` | Selects the `magi` profile and applies its bar height and vertical offset |
| `shell/magi/shell.luau` | Clock, workspaces, and status placement and widget options |
| `shell/magi/lib/look.luau` | Styling hooks for the clock, workspace markers, and status icons |
| `shell/magi/lib/tokens.luau` | Shared geometry, spacing, typography, and semantic colors |
| `shell/magi/themes/everforest-hard.luau` | Everforest Dark Hard palette for both appearance modes |
| `shell/magi/widgets/status/init.luau` | Combined Wi-Fi and volume widget using bundled state and controls |

## Setup

Install the baseline OmniWM release, then preview and apply selective Stow integration from the repository root.

```sh
stow --simulate --verbose --no-folding --dir=macos/mac-mini --target="$HOME" omniwm
stow --no-folding --dir=macos/mac-mini --target="$HOME" omniwm
```

The eight files link into `~/.config/omniwm` individually so OmniWM can manage its own default shell, generated definitions, and state. If an existing file conflicts, inspect and compare it before applying Stow. The Settings GUI can expand the concise settings file, so check the diff and link after using it.

Enable native startup in **OmniWM → Settings → General → Startup → Start at Login**. macOS manages the registration in **System Settings → General → Login Items & Extensions**.

## Development checks

Use the API definitions and bundled widget source from the installed stable release. While OmniWM is running, check the profile, widget status, and effective geometry.

OmniWM 0.9.5 removed `omniwm.l10n`. Use plain English for custom widget labels and retain state-dependent help from the bundled Wi-Fi helper.

```sh
omniwmctl ping
omniwmctl query shell-widgets --format json
omniwmctl query displays --format json
```

For interaction changes, switch workspaces by mouse and keyboard and check the active marker. Open Wi-Fi and volume independently and verify volume adjustment. Use a Stow dry run to check link ownership before changing the package layout.
