# MAGI — Codex project instructions

MAGI is a modular Quickshell desktop environment for Arch Linux and Hyprland.

Project root: ~/dotfiles/linux/magi
Live shell: .config/quickshell/magi/
Documentation: docs/

Start with `docs/README.md`. Follow current guidance over historical checkpoints.
Read `docs/architecture/current-system.md`, `docs/testing.md`,
`docs/generated-state.md` and `docs/phase-closeout.md` for ownership and checks.
Use `docs/current-roadmap.md` for outstanding acceptance, never as authorisation.

## Development rules

- Target the Quickshell and Hyprland versions installed on the user's machine.
- Verify Quickshell APIs against documentation for the applicable version.
- Preserve the working bar, expandable-menu animations and popup positioning.
- Preserve the existing Wi-Fi scanning, connection and password-entry functionality.
- Do not modify live QML during research without explicit approval.
- Do not restart Quickshell or modify Hyprland configuration without approval.
- Use nvim in editor instructions, never nano.

## Research standards

For research that informs implementation, cite the source, inspection date and
version or commit. Identify the relevant component, demonstrated behaviour,
compatibility limits and tests still needed. Keep routine changes proportionate.

Do not infer an implementation from screenshots or videos alone.
Check licenses before reusing code or assets.

## Documentation maintenance

Keep these files consistent with the implementation:

- docs/README.md — project status and research index
- docs/architecture/current-system.md — current components and ownership
- docs/architecture.md — chronological architecture journal
- docs/quickshell-reference.md — verified APIs and patterns
- docs/decisions.md — architectural decisions and debugging history

Store reference-project investigations in docs/research/.
Store render specifications and annotations in docs/design/.

## Current priorities

1. Preserve the accepted production baseline and protected operator state.
2. Resolve evidenced reliability debt with affected/full regression coverage.
3. Complete hardware acceptance only when the relevant device and authorization exist.
4. Follow docs/current-roadmap.md; do not begin a new feature phase automatically.

## Permanent production and closeout policy

- `~/dotfiles` is authoritative. Historical phase records never authorise restoring
  source or running live helpers. Use the desktop's managed worktree location for
  Codex isolation. Follow `docs/phase-closeout.md` before any approved retirement.
- For Settings recovery follow the README's retention guidance. Preserve referenced
  originals, schema boundaries, known-good and unresolved recovery points.
- Snapshot all operator-local dirty/untracked state, Settings, icon artwork and
  configuration symlinks before integration. Preserve local Hyprland, Ghostty, GTK,
  Yazi, lock, generated-theme and other customizations. Never stage settings.json or
  unrelated local edits. Stage exact paths/hunks only; never `git add .` / `git add -A`.
- From `~/dotfiles`, run `python3 linux/magi/tests/run-all.py --list` to select
  affected suites with `--only`. Run the full matrix for phase closeout. Internal
  assertions/Qt warnings must not be hidden by later PASS markers. Environment limits
  require specific evidence; unknown failures stop finalization.
- Preserve native lock ownership, isolated PAM and fingerprint broker checks,
  application-scoped Agent1 caller checks,
  detached launcher streams, shared Tray state/native menus, and external PipeWire /
  WirePlumber authority. Application icons are not MAGI semantic icons.
- Keep runtime/generated state in its intended XDG store, not Git. Theme Orchestrator
  remains the generated-theme writer; preserve current/previous/pending/conflicted
  generations. Do not introduce competing writers during cleanup.
- Update canonical docs and technical debt when architecture or acceptance changes.
  Keep consolidation separate from new feature work.
- Prefer direct tools. If authorised host Git transport is necessary,
  use one guarded helper for the final fetch/divergence/normal-push sequence. Never
  force push. Remove safe temporary builds/helpers after jobs complete; retain only
  evidence needed for unresolved review. See docs/phase-closeout.md.

## Static bootstrap versus generated payload

- Tracked dotfiles own canonical stable bootstrap hooks and static user configuration.
  Normal theme enable/apply/switch/disable must leave their bytes unchanged.
- Generated palettes, active pointers, runtime links, activation receipts and rollback
  journals belong in XDG runtime/data/state stores. Never commit them to clean status.
- New adapters should use committed optional/guarded bootstrap hooks. Enrollment must
  recognize the exact canonical contract without requiring prior journal ownership;
  foreign/modified hooks remain conflicts. Legacy mutation of Git/Stow source is forbidden.
- Converting existing writable enrollment journals is an explicit, preflighted migration,
  not a startup side effect. Preserve unrelated source and retain resumable intent until
  ownership transfer completes. Never let disable remove committed hooks.
- Live settings.json is exact-ignored and untracked; Schema.defaults() is authoritative.
  Do not recreate a tracked live settings file or use index-hiding flags.
