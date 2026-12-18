# Linux — Arch / ThinkPad T15g

The active desktop is **Arch Linux + Hyprland + Quickshell/MAGI**.
[MAGI](magi/README.md) supplies the Bar, Control Centre, Wi-Fi/Bluetooth surfaces,
first-party Notifications and Clipboard, the five-mode Hub, Calendar and Settings.
MAGI Apps is the launcher; Wallpaper management is embedded in Settings. Audio
provides output/input routing and grouped application volumes; Bluetooth supports
pairing, and System Tray hosts application icons and native menus.

Ghostty, Neovim, Yazi, Thunar, Starship, Fastfetch and btop form the surrounding
application stack. Theme Orchestrator lets supported applications opt in to MAGI's
semantic palette and application appearance. Hyprpaper supplies wallpapers; managed
Hypridle handles idle policy and the native MAGI lock owns locking, with Hyprmon for
monitor profiles and hyprpolkitagent for authentication prompts.

## Layout and Stow

- [`magi/`](magi/) is a Stow package plus its source, tests and documentation.
- [`t15g/`](t15g/) contains machine/application Stow packages.
- [`hyprland.lua`](t15g/hypr/.config/hypr/hyprland.lua) owns session startup,
  monitor configuration and shortcuts; review its hardware-specific values.

Install the applications first and back up existing configuration. Check each
Stow simulation before running the corresponding deployment command.

**Before stowing ChatGPT**, check `~/.local/share/applications/chatgpt.desktop`.
If it is a regular file, compare it with the [packaged launcher](t15g/chatgpt/.local/share/applications/chatgpt.desktop).
Stop if they differ. Otherwise, move the original aside in the same directory
before the dry run. If simulation, linking or validation fails, remove only the
new Stow link if present and restore the original. Discard the temporary copy
only after verifying the link target and file contents.

```bash
cd ~/dotfiles/linux/t15g
stow --simulate --verbose --target="$HOME" hypr ghostty nvim yazi
stow --target="$HOME" hypr ghostty nvim yazi
stow --simulate --verbose --no-folding --target="$HOME" chatgpt thunar
stow --no-folding --target="$HOME" chatgpt thunar
cd ~/dotfiles/linux
stow --simulate --verbose --target="$HOME" magi
stow --target="$HOME" magi
```

Use `--no-folding` on fresh targets so Stow visits individual files even when
parent directories are missing. Thunar keeps its managed shortcuts and actions
(`accels.scm` and `uca.xml`). Xfconf owns the live `thunar.xml`, including sort
preferences. The package ignore list preserves Stow 2.4.1's default exclusions.

MAGI's ignore rules exclude development files from Stow. Its
[installation guide](magi/README.md#installation-and-development) lists runtime
backends. Hyprland starts MAGI at login; do not run a second notification daemon.

Tracked application configuration contains stable bootstrap hooks; generated theme
payloads and journals live outside Git. Theme switching must not rewrite tracked
source. Live MAGI settings.json is untracked/exact-ignored, with schema 22 defaults
in code. Keep local preferences, backups, managed assets and generated state
separately backed up. Native lock and managed Hypridle need separate provisioning;
Stow alone does not install those services. See [ownership](magi/docs/generated-state.md).

## Quickshell and Qt updates

After a full Arch upgrade, run `quickshell --private-check-compat` before
restarting MAGI. If the build and runtime Qt versions differ, check
[Arch Extra](https://archlinux.org/packages/extra/x86_64/quickshell/) for a
matching rebuild first. Avoid partial upgrades and Qt downgrades.

The T15g fallback for Qt 6.12.1 is a local `quickshell 0.3.2-1.1` package
from [Arch's 0.3.2-1 recipe](https://gitlab.archlinux.org/archlinux/packaging/packages/quickshell/-/tree/341378af3c7a59abd642842b61a2831f89220ae9)
with only `pkgrel` changed. Keep the signed original for rollback, test the
rebuilt package against the installed Qt libraries, install with `pacman -U`
and repeat the check. The original build targets Qt 6.12.0, so rolling back
the package alone restores the mismatch. Leave Quickshell unpinned so a newer
official release (e.g. `0.3.2-2`) replaces the local build during a normal
`pacman -Syu`. Recheck compatibility before restarting the unlocked session's
MAGI instance.

If only the active workspace appears after startup, check `hyprctl -j workspaces`.
With Quickshell 0.3.2, the Bar can receive workspace names before their IDs.
Use Super plus an unused number to open a temporary workspace, then switch
back. This refreshes the list without restarting MAGI. Avoid Shift, which
moves the focused window.

## ChatGPT on Wayland

Follow [OpenAI's Arch Linux installation instructions](https://learn.chatgpt.com/docs/linux/linux-app).
The Arch installer (`install-arch.sh`) selects the system architecture, configures
the signed repository and prompts for a full system upgrade. On this T15g,
`chatgpt-bin` uses the `[openai-chatgpt]` repository. Check that `/etc/pacman.conf`
includes `/etc/pacman.d/openai-chatgpt.conf` and that package and database
signature checks remain enabled. Future full system upgrades (`sudo pacman -Syu`)
also update ChatGPT while the repository is enabled.

The `chatgpt` Stow package supplies only the user desktop entry. MAGI and GIO
use `Exec=chatgpt --ozone-platform=wayland %U` for a fresh launch. The desktop
ID and URI associations stay intact. Compare the override with
`/usr/share/applications/chatgpt.desktop` after upgrades for upstream changes.

For TPM-backed device access, check `/dev/tpmrm0` and `id -nG`. On this setup
udev grants the `tss` group access to the resource manager. If required, add
the intended user with `sudo usermod -aG tss "$USER"` and pick up membership
at the next login. Leave raw TPM device permissions unchanged.

## Shortcuts and status

The [MAGI shortcut table](magi/README.md#shortcuts) records the ten current routes,
including Super+A for Audio, Super+T for the non-persisting inline Bar Tray toggle,
Super+Space for Apps and Super+S for Settings. Apps, Clipboard and Emoji close when the compositor
clears the search focus grab. Settings and Notifications use on-demand focus.
Escape closes Hub after child interactions.

Older shell references in research/checkpoints are historical; the current shell
is MAGI. See [current documentation](magi/docs/README.md) for ownership and limitations
and the [closeout policy](magi/docs/phase-closeout.md) for ephemeral worktrees and
exact-path staging. `~/dotfiles` remains the persistent source checkout.

## Accepted Ghostty compositor blur

The Ghostty Stow package includes an application launch wrapper and desktop entry.
In Hyprland it negotiates GTK without the background-effect protocol, leaving
transparent-window blur to Hyprland; MAGI generates background alpha with native
Ghostty blur disabled. The user's `~/.local/bin` must precede `/usr/bin` on PATH.
A complete Ghostty quit/reopen is required once after installation, including any
single-instance owner. Direct `/usr/bin/ghostty` and direct D-Bus activation bypass
the wrapper. No session-wide GPU/environment settings are installed.

Normal MAGI launch, blur responsiveness and theme switch/restore passed native
acceptance on 2026-11-05. The accepted change is committed at `e251450`.
The separate MAGI Lua layer-rule experiment is test-only. See the
[blur audit](magi/docs/research/intel-blur-architecture.md).
