> 2026-11-05: post-0.57 consolidation preserves this historical journal. See
> [current findings and cleanup](review/post-057-consolidation.md); accepted blur,
> fingerprint and lock-theme work is no longer pending.

> Historical chronological journal. For current ownership, schema and roadmap, start at [the documentation index](README.md). Old deployment commands are not current authorization.

## Phase 14B — Audio routing and inline Tray toggle (2026-10-27)

Audio provides output/input selection, grouped application volumes, shared sliders,
content-fit sizing and contextual menu appearance controls. Super+A toggles Audio;
Super+T temporarily shows/hides Tray icons in the main-output Bar without saving
layout changes. Visibility modes are retired. Schema22 retains compatibility and
cleans the old field; WirePlumber remains routing authority and auto-switch is
deferred. The operator accepted the complete native checklist; native reload
evidence and all 22 final regression commands pass.
[Audit, decisions, tests and native evidence](design/phase14b-audio-tray-behaviour.md).

## Bluetooth pairing/authentication decision (2026-10-27)

The operator requested both a no-PIN speaker fix and support for future authenticated
devices. Quickshell 0.3.2 exposes Pair but no authentication UI callbacks or error
results. Use a narrowly scoped BlueZ Agent1 on the same helper connection that
initiates Pair; never claim the default agent or auto-confirm arbitrary requests.
Trust only successful intentional pairing. Preserve paired/trusted state after
connection failure. No bluetoothctl backend, profile-specific hacks, launcher/tray
changes or Settings schema changes. The operator confirmed native acceptance on 2026-10-27.
[Evidence and lifecycle rules](design/bluetooth-pairing.md).

## Phase 12H — native acceptance complete (2026-10-24)

The operator accepted automatic Ghostty activation, preserved transparency/blur,
independent-instance coverage reporting, the Application themes disclosure and
btop's corrected palette/enrollment. Final regression suites passed; schema is 19.
All-target preflight precedes per-target atomic publication, and runtime activation
starts only after complete publication. Publication failures block activation with
safe compensation where possible; activation failures remain local. This is not
global filesystem atomicity. Runtime status remains separate from Settings, and
Theme Orchestrator remains the sole generated-config publisher.
See [native results, architecture and exact inventory](design/phase12h-theme-activation.md).

## Phase 12G accepted — final ownership

The operator accepted Ghostty background-only alpha/blur, shared MAGI outer-panel
transparency including the Bar, global blur amount and exact default restoration.
Text/icons/controls/artwork stay opaque. Individual surface styles are preserved.
Whole-client opacity remains rejected. Theme Orchestrator is the sole Ghostty
publisher. **Transparency → Transparency & blur** owns shared controls; global
amount is explicitly compositor-wide and separate from participation. Schema 19
is neutral on migration. Phase 12H activation work remains deferred.
[Final acceptance, compatibility, tests and history](design/phase12g-window-visuals.md).

## Current Phase 12G extension: shared transparency and blur

The operator included MAGI menus and the Bar in one shared background-only
opacity/blur policy. The unified **Transparency & blur** page also hosts the
previously approved global amount. Native per-surface blur regions exclude
transparent input catchers; wallpaper/lock remain separate. Individual styles
are preserved underneath. This supersedes earlier application-only shell
exclusions below. Implementation, offline checks and operator native acceptance are complete. See [design](design/phase12g-window-visuals.md).

# MAGI — Decisions and Debugging History

## Phase 12G approved extension — global blur amount

After native Ghostty blur was visually confirmed working, the operator explicitly
approved a separate global control. **Appearance → Advanced shell styling → Global
blur** now offers opt-in amount (size 1–40). The UI clearly states that this affects
all blurred desktop surfaces. Passes, blur enablement, client opacity, fullscreen
and per-surface participation are untouched. Applications remains the separate
background-alpha/participation owner. Earlier prohibitions on global blur writes
below describe the application-only scope; this separate opt-in control supersedes
those prohibitions for blur size only.

See [Phase12G design](design/phase12g-window-visuals.md) for transactions and native acceptance.

## Phase 12G correction — application background alpha and blur

Whole-client opacity is rejected: native testing faded foreground content. Live
management was released and 1/1 opacity restored, with fullscreen 1 and blur 8/4
unchanged; the operator confirmed visual rollback. Corrected work is isolated.
Applications now proposes one native background alpha plus independent blur,
Ghostty as reference, and honest deferred/inherited support. Theme Orchestrator
remains the sole Ghostty generated-file writer; no competing overlay. The proposed
narrow no-blur handle never writes client opacity or global blur. Schema 19 is
redesigned before commit, production activation is unwired in this candidate,
and Phase 12H is not begun. Prior entries below are historical checkpoints.
[Current design, capability matrix, rollback and gallery](design/phase12g-window-visuals.md).



## Phase 12E — Hub editor and ownership (natively accepted)

Hub now has a first-class visual editor with a fitted production-frame preview and
contextual content/selector/toggle inspectors. Notifications and Clipboard own their
card border switches; shared card colour/width live in Notifications. Appearance
retains global design-system controls and explicitly named Settings navigation accent.
The Surfaces page is retired with every former option mapped. Schema stays 18.
Switch style is honestly labelled shared with Wi-Fi/Bluetooth; Hub toggle colour
continues to affect Hub-hosted Settings switches. Bar and CC editors remain unchanged.
The reviewed Phase 12E paths are integrated and natively accepted. Schema remains
18; the operator restored preferences and all protected local state is unchanged.
Phase 12F remains a separate future task.
[Ownership audit, test limits and review gallery](design/phase12e-hub-settings-ownership.md).


## Phase 12D — Control Centre visual editor (accepted and complete)

Control Centre has a first-class visual editor with ordered structural composition,
Primary/Secondary presentation assignment, inert production presenters and contextual
family/individual inspectors. Schema 18 migrates the previous visibility flags without
changing the initial appearance. The Phase12C drag board now accepts generic geometry
adapters; Bar regression remains covered. The implementation is integrated, schema 18 is saved, and native functionality and
the fitted left-preview/right-inspector layout are operator-accepted. Regression
and migration checks pass; Phase 12E remains separate.
[Architecture, migration, tests and review gallery](design/phase12d-control-centre-visual-editor.md).

## Phase 12C: family styling and contextual Bar ownership

Bar has a first-class navigation entry and Layout / Colours & Look / Behaviour
modes sharing an inert production-presenter canvas. Family geometry and background
are shared; Wi-Fi/Bluetooth accents are individual. Schema 17 preserves prior
appearance. Native editor and production Bar review are operator-accepted; schema 17 is saved.
Phase 12D is accepted; the Phase 12C architecture and Bar editor remain intact.
[Ownership audit, implementation, tests and previews](design/phase12c-bar-visual-builder.md).


## Phase 12B — upstream colours, stable semantics (2026-10-22)

Ship eight additions, including only canonical Nord. Prefer Rosé Pine distributed
CSS over stale root JSON and Tokyo Night resolved Day output over a local inversion
implementation. Preserve canonical RGB; derive only paired ink by contrast. Keep
the flat selector, seven accent choices, existing IDs and schema 16. Flag muted
and small accent text contrast for native review rather than recolouring upstream.

[Phase 12B evidence and limits](design/phase12b-theme-library.md).

## Phase 12A — safe embedded preview, existing save contract (2026-10-22)

Reuse production presenters with injected synthetic profile/media data, disable
activation and keep system dispatch outside the Settings preview. Reuse the
production section spacing helper; keep real tile dimensions, responsive column
clamping and compact expansion. Reorder only within controls/sliders/actions;
retain existing add/remove and keyboard boards. Drag motion does not publish
Settings. Drop and appearance edits follow the existing live-apply/auto-save
contract instead of introducing a second shadow document. Schema 16 preserves
old Hub selection colour and then separates it from toggle colour. Keep legacy
media `active` behaviour under Player available; add `playing` explicitly.
Offline shader limitations remain visible in the review evidence; no production
render workaround or hardware test was introduced. Native integration and visual
review passed; the operator explicitly accepted finalization.
[Detailed design and operator decisions](design/phase12a-control-centre-configurator.md).


## Phase 11A — fingerprint groundwork (accepted and complete)

Native test-only fingerprint state/packet/lifecycle models and synthetic enrollment
Settings previews are implemented. Production remains password-only, schema 15;
QML gains presentation text only. Direct fprintd broker selected for future
integration alongside the independent PAM password worker. Enrollment audit is
unknown due to denied D-Bus access; existing enrollment is protected. Some IPC
regressions are environment-blocked and reproduce on the accepted baseline; this
limitation is accepted for non-authoritative Phase 11A. The operator accepted
Security Settings and offline lock presentation; Phase 11B remains deferred.
[Design, evidence, previews, limitations and Phase 11B ledger](design/phase11a-fingerprint-groundwork.md).


## Phase 10C.2A — accepted non-authoritative display framework

Displays adds a preview-only layout editor, versioned profiles, a read-only Hyprmon
importer, a non-executing Hyprland planner and file-backed synthetic transactions
with an independent timeout watchdog. Main Settings remains schema15. Hyprmon
remains production authority; no live monitor apply or startup migration exists.
See [audit, architecture, previews and deferred physical ledger](design/phase10c2-display-manager.md).


## Phase 10C.1 — accepted and complete (2026-10-22)

Power & Idle is integrated with schema 15 and saved 300/600/0 policy. The
managed user service owns Hypridle and reads generated runtime configuration
outside Git. Default Apply, timed lock, DPMS wake, inhibitor refusal/recovery,
invalid ordering, manual lock and real suspend/resume passed the live gates.
First-character resume input and temporary suspend-listener activation passed. The original
canonical config is an emergency fallback only. The exact startup command passed an idempotent active-service check; a true
fresh login remains untested. The operator accepted finalization; protected local state is excluded.
See [ownership, acceptance evidence, rollback and remaining limits](design/phase10c1-power-idle.md).
No MAGI Lock/PAM redesign, Hyprmon replacement or Phase 10C.2 work.


## Phase 10B — accepted and complete (2026-10-21)

Optional external bars share the existing services. ShellScreen-keyed Variants,
origin-scoped status/Calendar and singleton Hub routing, Top/Bottom, horizontal
inset and edge offset are implemented with schema 14 defaults preserving the
single top bar. Each enabled output reserves 48 + edgeOffset logical px. The operator confirmed the physical dual-output, hotplug and geometry checks.
The operator accepted the standalone final state after leaving the office and
authorized the exact Phase 10B commit/push; protected local state is excluded.
[Architecture audit, policy, API evidence, tests, previews and vertical feasibility](design/phase10b-bar-multimonitor.md).
The startup guard is applied; the correction auto-reload was clean. Main output
prefers internal, then retained eligible main, then focused active output once,
then connector-name order. Keyboard shortcuts target the focused enabled output
without moving main; bar clicks retain their origin. The checkpoint records the initial live-reload incident
and authorized one-key settings repair. Physical checklist results and the final standalone snapshot are recorded there.
No lock/authentication, Hypridle or Phase 10C changes.

Phase 10A fallback correction: selected pack → same-ID MAGI Default → bundled
SVG placeholder. No parent inheritance or user overrides; [audit and previews](design/phase10a-icon-fallback.md).

## Phase 10A — accepted and complete (2026-10-20)

Baseline `649326c77022bd400bf241336894102d50ff0616` was synchronized at `0 0`.
MAGI Lock remains complete at production `magi-lock 0.1.0-3`; Hyprlock is retired,
Hypridle remains. This milestone does not change lock/authentication architecture.
Live review passed; Clipboard option B retains pinned-first ordering with newest-on-entry.
Phase 10C remains deferred; Phase 10B now has a separate review checkpoint above.
See [Phase 10A ownership, tests, previews and deferred work](design/phase10a.md).


> Phase 2E, including 2E.1/2E.2, is natively accepted. See the
> [final acceptance and source allowlist](design/runtime-phase2e-finalization.md).
> Dated earlier review status below is historical; final Hub persistence, Schema 12,
> explicit-location weather and retired-tool state are the accepted baseline.

## Phase 2E.2 native feedback decisions

Remain on Schema 12. Share navigation accent and toggle styles globally; use native 400/700 weights with Normal/Bold labels. Compact greetings retain local-hour boundaries. Add explicit-location Open-Meteo weather because the previous slot had no provider, with no automatic geolocation. Retain old notifications.enabled compatibility while removing only the Hub toggle. Reuse avatar border; add independent media width without changing progress. [Checkpoint](design/runtime-phase2e2.md).

## Phase 2E.1 — native review pending (2026-10-17)

Final operator feedback supersedes the earlier dot/retained-legacy-tool decisions: use accent icons/text for main navigation, pills for Appearance subsections, explicit Hub dismissal, measured cards, and shared Clipboard borders. Retire MFTrunk and Rofi by verified ownership; preserve unrelated dirty Hyprland integrations. Exact Rofi package removal requires operator sudo authentication. [Evidence, limits and native checks](design/runtime-phase2e1.md).

> Phase 2E.1: Hub uses Escape after child interactions; Super+Q is only an ordinary compositor application binding, not a Hub close requirement.

> Phase 2E.1 supersedes legacy-tool references below: MFTrunk and Rofi are retired; MAGI Apps is the sole launcher route. Earlier references record historical state.

## 2026-10-17: reconcile the accepted shell generation

Use shared semantic border overlays rather than per-surface systems; keep the selector
anchor independent of mode dimensions in either direction. Reuse canonical Settings pages
under Appearance and collapse application enrollment details without changing opt-in paths.
Use one notification card hierarchy and service-owned history retention, exempting critical
urgency and keeping active toast timeouts independent. Retain MFTrunk's advanced utilities
on a non-conflicting shortcut. Preserve exact primary CC colours and protected local state.
[Phase 2E decisions, limits and exact paths](design/runtime-phase2e.md).

## 2026-10-17 — Embed the canonical Wallpaper Manager

Reuse WallpaperContent in Settings and retire its normal standalone host. Keep service startup independent of presentation, route legacy open/close through Hub Settings, retain explicit directory drafts and use the existing GPU mask for thumbnails. Calendar measures its header/grid rather than duplicating offsets. Media keeps its accepted geometry controls and persistent empty card. No backend expansion, new settings or further secondary scope. [Evidence and native limits](design/runtime-phase2d.md).

## 2026-10-17 — Phase 2C Hub anchor and canonical Settings

Keep one Hub and independent utility models. Place a separate icon selector at two-thirds
of logical output height and bound all content above it, preserving mode-specific sizes.
Use stable mode IDs and shared semantic expanded-surface roles. Extract SettingsContent
once; keep the former window only as an internal test wrapper. Production actions and
legacy Settings IPC route to Hub Settings. Retain page instances, canonical persistence,
arrangers and Theme Orchestrator. A Settings-owned real-CC preview is the only shared
menu exception; subtract its scene rectangle from Hub input and clear it on session exit.

Remove Launcher background rendering/editors and permanent footer hints without deleting
unknown operator data; retain header artwork through the established mask with validated
fit/radius/border settings. Consolidate search and accessible icon actions. No new global
motion scheme, keybind map, notification ageing, Wallpaper mode or mftrunk removal.
Native operator acceptance is pending. [Checkpoint](design/runtime-phase2c.md).

Final v1 refinement: retain operator acceptance for MAGI, Hyprland, Ghostty, GTK/Thunar, Yazi and the tested Zen native-colour workflow. Implement minimal Zen aliases plus manual workspace colour/Copy UX; never modify native session storage. Correct only milestone-introduced Yazi comment whitespace and preserve its ownership rollback. Full validation and current limitations are recorded in the design document.

## 2026-10-14 — Theme orchestration ownership and activation

Enrollment UX correction: replace the off-screen shared preview with per-row confirmation and pending check state; report target-local errors and pause failed first activation. Reuse the exact operator-confirmed Zen profile. Add actual production-checkbox mouse tests instead of relying on direct service calls.

Implement the committed coverage architecture with the existing ten-theme registry
as canonical source, Python pure renderers and small independent adapters. Keep
Follow MAGI enrollment preferences/ownership outside protected Settings JSON.
Require concrete hook previews and compare-before-write removal; preserve edited
hooks as conflicts. Publish per target and retain independent failures. Fastfetch
has an ANSI inheritance adapter because its audited configuration needs no writer.
GTK3 uses a generated named theme and matching GSettings owner, preserving GTK4
CSS/icons/cursors. Zen remains installation-metadata resolved, explicitly
profile-confirmed, with generated CSS requiring restart. Subsequent operator
acceptance and the hybrid native-colour refinement are recorded above; see [design and validation](design/theme-orchestrator.md).


## 2026-10-12 — MAGI controls wallpaper; hyprpaper renders

Retain configured hyprpaper 0.8.4 and use its current runtime API, not historical
preload commands. Explicit per-output apply avoids wildcard precedence. Keep
selection/favourites/history in atomic XDG state, separate from Settings preferences.
Use bounded asynchronous Qt images in virtualized delegates, without a disk cache
or image-processing dependencies. Preserve all existing top-level shell surfaces.
Native acceptance is pending due to inaccessible runtime sockets; automated tests
are not a substitute for compositor reservation or visible desktop checks.
See [implementation and evidence](design/wallpaper-manager.md).


## 2026-10-10 — Expand catalogue without changing operator layouts

Keep `ControlCatalog` and the existing three presentation types. Share its pure
definitions through SettingsSchema rather than maintain separate allowlists;
the audit found Settings was offered but rejected as a secondary action.
Add four optional Hub routes and confirmed Reboot, preserving defaults/schema9.
Reuse Hub's collapse/focus path and the current Hyprlock-through-loginctl route.
Reboot uses the existing five-second second-activation safeguard, with visible
hover confirmation text. Unknown/unavailable catalogue invocations do nothing.
Defer screenshot capture coordination, Logout, Settings drag/drop and visual work.
See [audit, tests and review scope](design/control-centre-action-catalogue.md).

## 2026-10-06 — One utility host; preserve subsystem ownership

Consolidate Apps, Notifications, Emoji and Clipboard into `Hub`/`HubWindow` with
four explicit persistent content items. Reuse accepted exclusive overlay focus,
preserve mode-aware sizes and Launcher preferences, and keep anchored CC/Calendar
outside Hub. Preserve old service/IPC visibility contracts through guarded
synchronization. Keep notification activation, toast presentation and clipboard
capture independent of window lifetime. Remove the four old hosts after native
window/focus validation; retire the bell without migrating runtime settings.

Native checks confirm one stable layer address across mode changes and natural
previous-app focus restoration after dismissal; no focus-target cache is needed.
Mode changes preserve queries inside a session. Leaving Emoji invalidates pending
copy completion. Shared geometry adds only a48px selector row. No new Settings page.

During first live reload the new directory's implicit HubContent lookup failed;
an explicit local `qmldir` and import, followed by the normal source reload,
resolved it without restarting the process. Offscreen QtTest teardown must defer
quit until its handler returns. Settings reset expectations now omit the retired
bell. See [the milestone checkpoint](design/magi-hub.md) for evidence and limits.

## 2026-10-05 — Emoji as an independent, Hub-ready subsystem

Use pinned Unicode 17.0 fully-qualified data with license and reproducible
stdlib generation. Keep normalized deterministic search separate from reusable
content and temporary overlay host. Reuse clipboard handoff; do not add a capture
service or fragile paste injection. Persist bounded deduplicated Recents through
schema 9 Settings, with clear/reset and atomic limit reduction. Keep skin-tone
variants intact in results; defer a variant chooser. No Launcher coupling or Hub
extraction. Future Hub modes: Apps, Notifications, Emoji, Clipboard; CC/Calendar
stay separate. Baseline is committed Calendar `4f4205d`; Emoji stays uncommitted.
Same-turn double selection uses an immediate busy flag: Quickshell Process.running
updates asynchronously, so it cannot alone guard the selected sequence snapshot.
A regression covers copy completion after closing/reopening. See [review checkpoint](design/emoji-picker.md).

## 2026-10-04 — Shared time/date → Calendar

Reuse SharedStatusSurface's animation/focus lifecycle with one optional header
alignment property. Keep Calendar out of Control Centre's module definitions,
but coordinate via the same MenuController. Suppress normal time/date rendering
without removing their layout slots; present the same ClockState in the expanded
header. Calendar uses the existing bar layer/mask/reservation rather than a new
popup. Pure local-noon civil arithmetic separates dates from presentation; Qt
supplies localized labels. Reopen selects today; selection is session state only.
Schema 8 keeps all six preferences in Date & time, sharing formats with the bar.
No provider integration or new bottom-bar capability. Live operator checks and
focused regressions passed; [Calendar remains uncommitted for review](design/calendar-date-surface.md).


## 2026-10-04 — Application-only launcher

Choose a separate temporary overlay for immediate search focus, consuming outside
dismissal and zero reserved space. Share one model and delegate between list and
grid; avoid a provider/command framework. Use GIO for metadata visibility and
execution rather than Quickshell 0.3.1's limited DesktopEntry.execute(). Add a
private Ghostty terminal adapter because GLib2.88's fallback list lacks it.
Keep schema7 preferences in the existing writer; keep frequency in memory.
Replace SUPER+SPACE with MAGI and retain Rofi on SUPER+CTRL+SPACE. The existing
bar, Wi-Fi, notification and Clipboard implementations retain their ownership.
Tests and operator checks are recorded in the [launcher checkpoint](design/application-launcher.md).
Follow-up: store exact user-hidden IDs in additive schema7 preferences, filter
before ranking, and provide a contextual Hide plus Settings Restore. Reset
Launcher deliberately clears hidden IDs and says so in the UI. No inferred
blacklists. Extract application icon lookup behind `LauncherIcons.resolve` without
adding an icon-pack subsystem. Operator accepted Neovim-in-Ghostty and grid as a
functional foundation; broad grid redesign is excluded.
No commit/push is authorized by this implementation checkpoint.


## 2026-10-04 — retire the superseded shell stack

Retire Waybar, swaync-git, Noctalia and cliphist using pacman package removal
without recursive dependency removal or an orphan purge. Unstow deployed legacy
configuration before deleting its repository package. The systemd Stow package
contains only SwayNC mask/greeting machinery, so retire it entirely after package
removal and reload the user manager. Remove the obsolete SwayNC layer rules only.
Keep wl-clipboard, all shared dependencies, Hypridle/Hyprlock and existing cliphist
database contents. The pre-existing generated SwayNC greeting diff is superseded
by intentional whole-package deletion; unrelated dirty files remain untouched.
Earlier dated rollback decisions remain historical. No MAGI feature/QML changes,
restart, commit or push. [Audit/validation/checkpoint](research/legacy-shell-retirement-checkpoint.md).

## 2026-10-03 — first-party Clipboard boundary and privacy

Quickshell 0.3.1's text-only, focus-limited clipboard cannot implement the requested
background MIME history. Use one small MAGI ext-data-control capture helper and a
Python history worker behind a JSON-lines service, with wl-copy only for restoring
explicit payloads via stdin. This avoids importing cliphist's existing private
database and lets the initial/sensitive offers be rejected before any byte request.

Choose memory-only history by default, optional versioned private SQLite storage,
count/byte/image limits and explicit clear/erase controls. No application identity
is available; sensitive hints are best-effort and pause remains necessary for
unmarked secrets. HTML-only offers are converted to plain text; actual plain
alternatives are preferred. wl-copy advertises plain aliases even for supplied
HTML, so that live fixture is literal plain text; HTML conversion is model-tested.

Clipboard gets its own compact window and search/keyboard interface, reusing the
palette, icon and fullscreen services. SUPER+SHIFT+V is conflict-free; SUPER+V
keeps its current floating action. Remove only the legacy cliphist watcher startup.
Guard restore/pin/delete while search results belong to an older query, preventing
rapid typing+Enter from acting on a stale selection. Operator reports core
interaction checks working; final whole-shell visual review remains separate.
The operator then reported that the initial layer's Exclusive keyboard mode blocked
typing in other windows. Replace it with a normal FloatingWindow and a narrow
class+title Hyprland rule, preserving focused search on open and standard desktop
focus switching while it stays open. No fullscreen input mask or bar change.
The operator passed that correction. The2026-10-04 resume audit confirms the old
cliphist watcher was successfully stopped and its packaged service is disabled/
inactive with no startup enablement. Its existing database was left untouched.
See the Clipboard checkpoint for final tests, runtime evidence and exact path scope.

## 2026-10-03 — MAGI permanently owns desktop notifications

Activate the existing NotificationServer synchronously from production ShellRoot
completion. Do not auto-activate inside the singleton: the first focused attempt
made service/test imports claim a private bus unexpectedly. The corrected fixture
proves automatic ownership and reload continuity without an IPC activation call.

Remove SwayNC and its greeting updater from Hyprland login startup, repoint
`SUPER+N` to MAGI, disable the greeting timer and mask `swaync.service`. Disabling
alone is insufficient because the installed session-D-Bus service names map back
to that unit. Preserve the package, config, scripts and tracked unit sources.
Represent the mask declaratively through the existing Stow systemd package. Since
Stow rejects absolute symlinks in deployed trees, use an ignored package-local
`/dev/null` target behind a relative unit symlink. Fresh-target simulation proves
the mask resolves correctly and installs no timer enablement links.

Also remove QuickActions' obsolete SwayNC DND query/set path. A production reload
demonstrated why: its early status query D-Bus-activated SwayNC before ShellRoot
completion. MAGI Settings remains the accepted sole DND source. Clean restart/live
toast/history/Centre/DND checks pass; one main layer and48px reservation remain.
See [the durable migration checkpoint](research/permanent-notification-ownership-checkpoint.md).

## 2026-10-03 — First-party notifications, gated daemon handoff

Build on `d539b9b` using Quickshell 0.3.1 NotificationServer and native action/close
APIs. No handwritten notification D-Bus server. Retain bounded text snapshots in
memory after expiry, invalidating native actions and image-provider URLs on close.
Default100 records, maximum500; transients skip history. Disk persistence is a
deliberate follow-up, avoiding arbitrary binary/sensitive payload serialization.
Replacements keep returned ID and update the existing toast. Installed0.3.1 has
two API limitations: same-identifier action labels retain stale text (confirmed on
private bus), and fully identical updates have no observable receipt signal.

QuickActions remains the DND entry point. Once activated, MAGI's Settings state
suppresses ordinary toasts while retaining ordinary history; critical may bypass
DND but never true compositor fullscreen. Timeout0 stays live; -1 uses5s default
(critical -1 stays live); positive sender timeouts remain milliseconds. Overflow
goes to history without replay. No persistence capability is advertised.

Separate bounded Centre and zero-reservation toast host preserve shared-status
ownership. Notification windows start62px from output top (48px bar +14px gap).
Explicit toast Region geometry follows both card slide and ancestor reflow;
Region.item alone observes only the immediate Item geometry in0.3.1. Closing or
suppression removes input immediately. The focused stacked geometry test passed.

Bluetooth visibility and grouped primary/secondary icon-state styling complete
the two accepted carry-forwards without changing service lifetime or primary
accent selection. Settings schema5 preserves operator preferences and adds the
bell entry. No Clipboard work, daemon disable/removal, startup edits, commit/push.

Private-bus/model/Settings tests passed. The operator approved a temporary stop of
swaync.service; MAGI PID1548 now owns the name, explicitly verified before sends.
Activation approval is ShellRoot PersistentProperties state, surviving QML reload
but resetting on process restart; it is not a permanent source/startup switch.
Live replacement and safe action delivery passed. The operator subsequently reported
all checks passed and supplied Centre/toast screenshots: presentation and the bounded
single-output live checklist are accepted. Permanent migration is not authorized.
Native geometry exposed conflicting exclusiveZone/exclusionMode setters; notification
panels now set only Ignore, measuring y62 with no additional reservation.
Post-acceptance snapshot confirms fullscreenfalse, main layer alpha1, no idle toast/
Centre layers and unchanged 48px reservation. SwayNC's competing start failed;
MAGI remains owner. Screenshots show sender `<i>` tags literally under intentional
PlainText rendering; safe markup handling is polish follow-up, not silently added.
See [the checkpoint](research/notifications-toasts-checkpoint.md).

## 2026-10-02 — Continuous header geometry and inline Wi-Fi session

The visual/state sprint keeps the accepted combined host, registry and semantic
navigation. Header progress is now independently animated: changing module widths
cannot reinterpret/jump its current position. One real status Row survives, with
no proxy/duplicate click targets. The phase durations remain180/140/90ms opening
and70/120/160ms closing. Visual acceptance is pending.

Wi-Fi password entry moves into the selected row. Network service calls remain
unchanged; the plugin owns pending callbacks so deleting/scrolling a row cannot
lose completion. Secret text is cleared on submission/cancel/navigation. Leaving
the view does not pretend to cancel NetworkManager. Anchored fallback owners gain
same-view geometry retargeting so an inline form is not clipped at the old height.
Native fallback keyboard acceptance remains unverified.

Central state selectors replace raw workspace IPC and scattered icon thresholds.
Media retains an honest empty state; Volume's bar interaction becomes mute/wheel,
with its redundant single-slider view removed. Semantic color alpha is applied
separately from SVG RGB tint to preserve both internal artwork opacity and muted
presentation. Additive schema3 settings preserve existing values; current user
status-size selection18px is retained (default26px).

See [the sprint ledger](design/visual-refinement-checkpoint.md) for measurements,
files, tests and required operator checks. This entry records implementation,
not operator acceptance or a commit.

## 2026-10-01 — First-party SVGs use explicit semantic tint mode

The partial built-in `magi-default` pack contains the operator-supplied 24×24
exports byte-for-byte and declares MAGI Legacy as its parent. Missing artwork
therefore falls back without pack-specific conditionals in consumers.

SVG descriptors declare `semantic` or `fixed` color mode. Semantic mode uses
the rendered SVG alpha as the mask for the caller's theme color, preserving the
first-party library's white-plus-opacity hierarchy across dark and light
themes. Fixed mode preserves source colors for future logos and multicolor
assets. MAGI does not infer mode from fill values or generate palette-specific
SVG variants. See the
[validated checkpoint](research/magi-default-icon-pack-checkpoint.md).

## 2026-09-28 — Presentation-aware Control Centre catalogue

Control Centre controls are instances of one catalogue contract, with declared
tile/action/slider/detail presentations, rather than fixed row-specific QML
arrays. Settings schema v3 owns independent ordered primary and secondary
instances. Service availability, bar placement and Control Centre placement
remain separate. Volume and Brightness are sliders; the production primary
default is Wi-Fi, Bluetooth, Low Power and Airplane Mode.

Airplane Mode composes the existing Network/Bluetooth owners; Caffeine binds a
Wayland IdleInhibitor to the existing bar window; platform, NetworkManager,
SwayNC and login1/systemd operations stay behind a bounded replaceable adapter.
Hibernate and Shutdown require two activations within five seconds.

Local full icon packs use a validated manifest and managed XDG storage. Normal
UI SVGs retain a canonical 24×24 canvas and internal negative space. Incomplete
packs inherit and ultimately fall back to MAGI Legacy; no consumer imports a
pack-specific path directly.

Reconciled on **2026-09-26** against source HEAD
`35c282012f2d749081a3f8b1821f01bf0b8aa6ea` plus the current uncommitted
production-plugin integration. Paths are relative to
`.config/quickshell/magi/`. Earlier debugging reports remain historical;
new runtime results are labelled explicitly.

## Verified Git references

Local Git history confirms these commits and subjects:

| Commit | Subject |
| --- | --- |
| `08e06454cbba9e3f5e8b15310fb15e8e00b35ed5` | magi: checkpoint expandable menus and Hyprland integration |
| `1a3a2f0b1ed59a87f1dd414d94e0bab52f5c4141` | magi: fix expandable menu positioning |
| `e375e5ee95e82f5609c2aeb4b880b21eb38b1086` | magi: add modular expandable menu content |
| `12a6d4ea85a2d40a4a26ce83c6a3224f15337a5a` | fix(magi): enable keyboard input for wifi password prompt |
| `c46d15b71f25054e987ed1614654604d8c5480c9` | feat(magi): add status plugins and wifi network menu |

Commit existence/subjects are verified history, not proof of test outcomes.
The positioning commit's diff was also inspected for the window-reference,
watcher and mapping changes described in D003.

## D001 — Keep bar reservation independent of menus

The production combined PanelWindow begins at output-local `(0,0)`, spans
the output for painting/input masking and explicitly reserves 48 logical
pixels. Menu height, animation phase and catcher state do not change the
exclusive zone. Runtime sampling on 2026-09-26 held reservation at
`[0,48,0,0]` through real-plugin interaction and fullscreen.

Anchored rollback preserves its native 48px bar and separate PopupWindows.

## D002 — Separate menu presentation from plugin content

ExpandablePlugin owns pill expansion, popup geometry and content opacity.
`menuContent` supplies a Component to its Loader (lines 27 and 397).
Commit `e375e5e` records modular expandable content.

Volume, Wi-Fi, Bluetooth and Control Centre now adopt the shared interface
through the same settings-driven registry as other bar plugins. Plugin content
supplies its own dimensions and visual header; Bar owns Region, catcher and
native keyboard eligibility. Selected-host Loaders remain alive while closed
to preserve view-session state.

## D003 — Use explicit window-relative popup positioning

Historical problem: two expandable pills in a right-aligned Row could have
popups offset from their pills, with offsets depending on interaction order.
Earlier session notes report unsuccessful experiments involving anchor
rectangle dimensions, a watcher without changing anchoring strategy, and
an undefined root.QSWindow reference. These experiments were not reproduced
or independently established from complete historical diffs in this audit.

Verified fix: commit `1a3a2f0b1ed59a87f1dd414d94e0bab52f5c4141`, dated
2026-09-20, passes the actual bar PanelWindow to both test instances and
uses window-relative mapping with TransformWatcher.

Current rollback source at `components/bar/menu/AnchoredPopupHost.qml:23`
watches the bar contentItem and pill. Anchor x/y bindings read watcher.transform and
round `barWindow.contentItem.mapFromItem(root, 0, root.height)`. The popup
uses anchor.window, with PopupAdjustment.None. The watcher read establishes
reactivity; mapping alone does not. See the
[version-specific reference](quickshell-reference.md#f002--transformwatcher-as-a-binding-dependency).

Earlier notes report that the user stress-tested the two-menu result.
The audit confirms the saved implementation, not a new stress-test result.
Preserve this positioning baseline until a separately reviewed test
supports any replacement, including screen-edge adjustment changes.

## D004 — Retain the current animation baseline

Source: `components/bar/ExpandablePlugin.qml:41` (timings), line 92
(coordination) and lines 202, 231 and 263 (animations).

| Path | Sequence |
| --- | --- |
| Full opening | Widen 180ms, then reveal vertically 140ms while content fades in over 90ms concurrently. |
| Full closing | Fade content out 70ms, retract vertically 120ms, then narrow 160ms. |

All animations use OutCubic. The phase values are collapsed (0), widening
(1), revealing (2), open (3), fading out (4), retracting (5), narrowing (6).
Popup visibility follows revealedHeight > 0, including retraction.

Interrupted paths stop the animations and use current width/height/opacity.
Opening at full width proceeds directly to reveal; closing before a reveal
proceeds to narrowing. Reopening with a partly narrowed but still revealed
panel first retracts it. Consequently, full-path timings are not universal
interaction durations. MenuController sets the requested ID immediately;
outgoing and incoming animations are not serialized.

Preserve timings and sequencing during unrelated migrations. Rapid-switch,
reversal and lifecycle behavior still require dedicated tests.

## D005 — Preserve Wi-Fi semantics during host migration

Historical sessions reported working scanning, connections and password
entry. Current source confirms the implementation, but the audit performed
no network or keyboard test. The password-focus fix is recorded in commit
`12a6d4e`; current password-window code begins at
`plugins/bar/wifi/Wifi.qml:479`.

The 2026-09-26 migration kept `services/Network.qml` unchanged, moved the
network browser to `WifiMenuContent.qml`, and retained a separate
`WifiPasswordWindow.qml`. A secured selection closes and fully retracts the
combined browser before the password PanelWindow receives focus; a candidate
keeps scanning active through the handoff.

The operator passed known/open/PSK connections, scanning, radio control,
bounded list scrolling, masked entry, Enter/Connect/Cancel, incorrect-password
feedback, retry and successful connection. This satisfies the migration
equivalence checkpoint on the tested network environment.

## D006 — Combined host is the production plugin architecture

`MenuHostSelector.qml` instantiates only the selected adapter. Production
selects `CombinedMenuHost`; `AnchoredPopupHost` remains rollback. Bar owns
one registered active pill, input Region, consumed outside-click catcher and
OnDemand eligibility. MenuController remains a semantic string controller.

The production runtime and bounded anchored fallback both passed on
2026-09-26. New plugins target the combined architecture; retiring the
fallback requires a later decision.

## D007 — Share durable system state across dedicated menus and Control Centre

Audio, Bluetooth, brightness, network and battery state live in services.
Dedicated menus and Control Centre read and mutate the same service objects.
Wi-Fi selected/pending/error state remains plugin-owned because it belongs to
the browser/password interaction session.

Bluetooth connect/disconnect is offered only for paired/bonded devices.
Battery is displayed only when BlueZ exposes it. Pairing-agent UX and
device-specific modes are deferred.

## Open decisions

- Multi-output ownership, hotplug, fractional scaling and row collisions.
- Final render-driven Bluetooth name/header presentation and optional battery.
- Bluetooth pairing-agent UX and device-specific features.
- Wi-Fi timeout, enterprise-security handling and adapter failover.
- Settings validation/persistence and final theme/styling adoption.
- Stabilization period and criteria for retiring anchored fallback.


## D008 — The status cluster is one expandable composition

On 2026-09-26 the operator clarified the render: independent compact pills
are the collapsed state of one shared surface. Combined production now uses
`SharedStatusSurface.qml`, persistent plugin visuals/bodies and internal module
navigation. This supersedes D006's per-plugin combined presentation, while
retaining its native window, fixed reservation, focus, dismissal and fallback.

The actual right Row stays alive inside the expanding silhouette. Module
changes fade/resize in place; they do not collapse the shared surface.
MenuController adds only semantic ID history. Wi-Fi's shared closing phase
still gates its separate password window. No device/network service was
rewritten. Source/static/startup checks are complete; operator visual review
and interaction regression checks remain pending for this new presentation.


### D008 follow-up — settle dependent state before starting transitions

The first shared-surface review confirmed its composition but exposed stuck
collapse and missing reopened content. The real-component regression reproduced
selection handlers reading the previous derived `requestedOpen` value. Defer
selection and compact-width synchronization with `Qt.callLater`; do not change
animation timings or add a forced-collapse workaround. The 41-step offscreen
regression passes after the correction. The operator subsequently passed all
three requested rechecks: complete collapse, repeated/rapid Control Centre
reopening and in-surface Bluetooth detail/Back navigation. This accepts the
bounded structural checkpoint, not an unperformed full service/focus/fullscreen
regression. The correlated live log remained clean.


## D009 — Freeze architecture; measure the render before styling

The 2026-09-26 literal-render pass freezes the accepted shared-surface lifecycle.
The original 6000×15000 render is measured in source pixels, with an explicitly
chosen logical scale rather than treating source pixels as display pixels.
Control Centre is the first reference consumer of scoped RenderTokens and
per-view presentation fields; other detail styling remains unchanged. Missing
custom assets/profile/media/action capabilities are recorded deviations, not
invented controls or empty padding. The 44-step geometry/lifecycle regression
passes. The subsequent CC screenshot shows the reference tile/slider treatment;
the operator confirms Wi-Fi/Bluetooth detail-return height restoration. Full
literal fidelity remains limited by the explicitly omitted modules/assets.


## 2026-09-26 — Settings product constraints and proposed foundation

**User-directed constraints:** freeze the accepted shared status surface; use a
normal movable desktop window for Settings; preview/apply safe settings live;
Catppuccin Mocha is the default/reference palette. The render's geometry remains
a reference, while its sampled colors are not canonical. The extra CC battery
status row is not final product composition and is to be removed during module
configuration implementation. No production change was made for this entry.

**Proposed, awaiting review:** [Settings architecture](design/settings-architecture.md)
and its [v1 example](design/settings-schema-v1.example.json). One settings writer,
explicit migration from the current flat file, semantic color/icon registries,
master/per-role roundness, ordered CC module definitions and three initial pages
(Appearance, Bar, Control Centre). Settings values do not become host/lifecycle
controls. Profile data is opt-in and media uses real MPRIS state.

The source audit at `5215bbef5fa3573295c1c1101059d62da502892c` found placement-owned
plugin lifetime and no general same-view height retarget. Test stable detail-view
availability and safe structural-change deferral before exposing arbitrary
placement/layout editing. First proposed checkpoint is S1 migration/persistence;
rollback requires matching old code with its original settings backup. See
[bounded evidence](research/settings-spike-references.md) for API versus proposal
boundaries. No live runtime validation is claimed by this documentation spike.


## 2026-09-27 — S1/S2 implementation checkpoint

The approved configuration core and theme foundation are implemented. See
[the exact implementation/test record](research/settings-foundation-checkpoint.md).

- SettingsStore is the sole writer. Pure migration/validation preserves raw
  unknown values while exposing safe defaults; startup does not rewrite JSON.
  Explicit save serializes revisions through a Python stdlib helper, preserving
  a pre-schema backup, symlink target, file mode and atomic replacement. Disk
  snapshot conflicts stop saving; advisory locks cannot exclude unrelated editors.
- Stable nonvisual module sessions were pulled forward from S4. Bar visibility,
  view availability and service lifetime are independent; idle-deferred placement
  avoids destroying password/animation state. MenuController remains semantic.
- Ten licensed/pinned palette definitions feed semantic Theme roles. Render
  geometry remains authoritative; sampled colors no longer bypass Theme.
  Radius multipliers are live preferences; layout minutiae stay design tokens.
- Same-view width/height retargeting reuses existing animations without closing
  the surface. The expanded 48-step regression passes.
- Anchored hidden details use the actual CC trigger; visible anchored pills keep
  the original adapter. No invisible registration pill is introduced.
- The resumed runtime check caught unsupported Object.fromEntries in diagnostic
  IPC, replaced by a plain loop. Final logs are clean; tests and 48px geometry pass.

Settings GUI, real icon registry, configurable CC rendering and profile/MPRIS
are not included. CC's extra battery summary remains marked for S4 removal.
No new fullscreen/pointer/network-password operator acceptance is claimed.


## 2026-09-27 — Semantic icons, configured CC and Settings window

[Implementation and accepted operator checkpoint](research/settings-application-checkpoint.md).
Use data descriptors and one Icon renderer; retain installed legacy glyphs as the
initial pack, with guarded bundled SVG references and deferred user import.
CC order/enable/assignment data selects explicit live ControlCatalog callbacks;
no commands or QML in settings. Keep default tiles, remove the redundant battery
row, wrap requested columns and use the accepted same-view retarget path. Defer
layout during password/pending network sessions. Settings uses one lazy normal
FloatingWindow and the existing writer, with explicit save/conflict diagnostics.
No Hyprland floating rule or shell focus exception is introduced. Automated suites
and production mapping/48px startup checks pass. The operator subsequently
confirmed the requested window, page, live configuration/persistence and hidden
detail checks. Read-only follow-up confirms saved settings, clean logs and the
unchanged one-layer/48px baseline. User-selected settings were preserved.


## 2026-09-27 — Explicit profile, real MPRIS and managed assets

[Implementation and operator checkpoint](research/profile-media-icons-checkpoint.md).
Advance settings to schema v2 through a pure v1→v2 migration; retain SettingsStore
as sole writer. Profile information is opt-in and never inferred from the system.
Imported avatars and SVGs are content-addressed XDG assets, while settings store
only validated managed IDs. Permit the exact inert SVG 1.1 doctype used by common
design tools, but continue rejecting entities, arbitrary DTDs, scripts, external
resources and unbounded content.

Wrap Quickshell MPRIS in one semantic service. Explicit preference wins; otherwise
prefer a retained/playing player and deterministic stable ordering. Only real
metadata is displayed. Capability-check transport actions, bound/cache artwork,
and remove the media region when no suitable player remains. Profile/media are
optional Control Centre body regions and retarget the already-open shared surface;
they do not create another host or change reservation.

Because Quickshell's app ID is process-wide, identify Settings by the exact pair
`org.quickshell` + `MAGI Settings`. The Hyprland rule floats, centres and initially
sizes only that client; it does not alter the shell layer or normal WM control.
Operator checks accepted profile/avatar, real media controls/removal, SVG override/
fallback, Settings desktop behavior and unchanged core modules. Multi-player on
real clients, multi-output and fractional scale remain unverified.


## 2026-10-03 — palette-derived primary tile shading

Operator functional review of the visual/state/morph sprint passed. The bounded
follow-up sets fresh/reset status icons to18px without changing saved preferences.
Primary tile background/border shades default to+28%/+48% darkening respectively,
each derived from the assigned semantic accent. Signed shade controls use the
current palette's Background/Text as dark/light endpoints (reversed in light
palettes), with zero preserving the accent. No raw colors or Mocha-only branches.
Active icons retain Text; Off-state preferences, border width and unboxed secondary
actions remain unchanged. Final new-shade visual acceptance is pending; see
[the checkpoint](design/visual-refinement-checkpoint.md).

## 2026-10-03 — per-control semantic accents and compact Bluetooth

Settings schema v4 adds `accent` to each primary Control Centre entry. The palette
registry owns the selectable role list; settings persist a role name, never RGB.
Rendering resolves selected role → current palette color → global background/border
shade. Invalid roles fall back deterministically to the module catalogue default,
then the palette accent. The v3→v4 migration preserves the established defaults:
Wi-Fi Teal, Bluetooth Blue, Low Power Green and Airplane Lavender.

Bluetooth now has a fixed30px, icon-only compact presentation in off, enabled and
connected states. Connection changes only its semantic icon. Device name, battery
when exposed, scanning and connection controls remain in the same detail Component;
no service or shared-surface lifecycle behavior changes.

Operator review accepted semantic accent selection, live palette-derived background/
border shading and removal of the connected-device name from the compact bar.

### Deferred next-milestone decisions — not implemented here

1. The compact Bluetooth bar indicator should exist only while at least one device
   is connected. This will affect bar presentation only: the Bluetooth service,
   Control Centre tile and shared-surface detail view must remain independently
   available. The current close-out deliberately leaves the configured icon visible
   in off/enabled/connected states until that lifecycle change is implemented and
   tested as a separate milestone.
2. Generalize the palette-derived shade model into reusable inherited primary and
   secondary icon-state styling. A shared style should combine semantic ON/OFF
   palette roles, signed shade adjustment and state strength/opacity. Containers or
   groups provide defaults; individual controls override only when needed. Do not
   duplicate complete state settings per button.


## 2026-10-16 — Settings foundations and native checkpoint

Reuse the existing palette/roundness and RoundedArtwork mask. Keep visual metrics scoped to Settings and retain native control semantics. Preserve visited Settings pages for explicit-save drafts; retain move buttons and stable keys rather than adding drag-and-drop. Automated checks pass; native acceptance and commit remain pending. See [Phase 2A](design/settings-phase2a.md).


## 2026-10-16 — quiet Settings composition

Use flat navigation with an active marker, compact native-control styling, and soft grouping only for configured Control Centre entities. Keep all settings visible and preserve native activation semantics. Remove schema details from routine save feedback. Correct the test fixture to resize the backing window rather than only implicit preferences. See [Phase 2A.1](design/settings-phase2a1.md).


## 2026-10-16 — Settings direct arrangement

Phase 2A.2 supersedes the earlier decision to defer drag ordering. Preserve stable keyed delegates across previews, and commit through page-owned existing writers on drop. Cancel stale previews when canonical order changes; do not persist hover or invent a second Bar model. Retain discoverable Alt+arrow/Home/End keyboard ordering and a derived Available lane. Native interaction acceptance remains pending. See [checkpoint](design/settings-phase2a2.md).


## 2026-10-16 — final Settings feedback

Remove redundant configured-row switches while preserving disabled records as Available. Keep the accepted drag system and use a 50px primary row. Use marker/text selection independently of focus. Collapse healthy theme diagnostics but expose errors/manual requirements and preserve enrollment handlers. Let child controls consume Escape before closing Settings; retain the existing Hyprland Super+Q binding.

Future product direction favours integrating Wallpaper Manager into Wallpaper Settings; a future Hub mode remains conditional on later composition. The planned Hub selector is Apps, Clipboard, Notifications, Emoji and Settings. Wallpaper palette extraction/automation remain deferred behind the existing palette/orchestration boundary. See [scope and evidence](design/settings-phase2a3.md).


Final Phase 2A.3 native feedback: use concise collapsed target states (Applied, Reload, Restart, Relaunch, Next launch, New shell, Manual step, Deferred, Error), with no wrapping. Unknown future wording falls back to Details rather than leaking adapter prose into the narrow column. Preserve full expandable status and automatic visibility for errors/setup/manual requirements.


## 2026-10-17 — Runtime visual Phase 2B

Restore explicit optional Notifications placement and add optional Clipboard through Hub.toggle; neither is a default Bar icon. Reuse profile keys for greeting/name plus weather slot and optional third line. Use the same pill radius for workspace cells, bound cropped artwork before masking, and correct component ink against actual shaded fills without palette changes. Fit secondary action cells independently of primary columns; retain all catalogue routes, service ownership, anchors, animations and 48px reservation. Native review remains required. See [checkpoint](design/runtime-phase2b.md).


2026-10-17 native correction supersedes the initial neutral-off tile and circular-avatar choices. Restore accent fills/rims, rounded-square avatars and direct slider icons. Mask image content inside the frame and smooth mask alpha; preserve all layout and interaction contracts. [Evidence and review boundary](design/runtime-phase2b.md#native-feedback-corrective-pass--2026-10-17).


Primary icon state roles now influence accent lightness instead of replacing configured accent hue. Preserve configurable off tone/strength and contrast against actual tile fill. Keep one Control Centre appearance UI location with a real pinned runtime preview; no duplicate preview component, decorative chip, persisted preview state or backend rewrite. [Appearance/preview checkpoint](design/runtime-phase2b.md#control-centre-appearance-and-pinned-preview--2026-10-17).


Supersede page-scoped preview and automatic primary-icon contrast search: operator tuning requires continuous accent-derived tone/shade/strength changes and persistent preview across all Settings pages. Keep existing controls and schema 11; add only a compact global preview-close affordance. [Live-tuning checkpoint](design/runtime-phase2b.md#settings-session-live-tuning-correction--2026-10-17).


Supersede earlier Phase 2B accent-hue interpretations with exact committed 7afd1c6 behaviour. Port only the colour path, remove primaryIconInk and tile-level opacity/focus-rim overrides, and test exact old/current production equivalence. Retain accepted non-colour improvements and current UI labels/keys. [Exact colour restoration checkpoint](design/runtime-phase2b.md#exact-7afd1c6-colour-restoration--2026-10-17).


Use bounded integer profile sizes and explicit section gaps, defaulting to existing 16/12/11px text and 20px spacing. Hidden sections use the preceding visible section’s outgoing gap once, never summed skipped gaps. Retain Schema 11, exact restored colours, outer/internal padding and Settings-session preview. [Final tuning checkpoint](design/runtime-phase2b.md#final-profile-typography-and-section-gap-tuning--2026-10-17).


2026-10-17 Notifications native follow-up: Following positive native review, remove the remaining Notifications toggle label and size its surface from production content, capped at the existing 640px tall size. Preserve the fixed selector anchor and existing scroll/actions semantics; do not redesign accepted Hub composition. [Checkpoint](design/runtime-phase2c.md#native-notifications-refinement--2026-10-17).


## Phase 9B resume-input investigation — paused

The failed production resume remains under investigation; no input-acceptance
change or visual rollback is made. Bounded, opt-in development diagnostics and
NativeInput ordering characterizations preserve fail-secure readiness. Installed
0.1.0-2 remains untouched; host IPC validation and operator review are required
before another live test. See [evidence, protocol findings and recovery plan](design/lock-screen-phase9-resume-input-investigation.md).


Phase 9 resume compatibility follow-up implements a fixed two-event, 100 ms
early-input slot, authoritative-modifier replay, lifetime invalidation and explicit
unknown Caps state. Full host validation and audited 0.1.0-3 packaging remain
pending; installed 0.1.0-2 is unchanged. No live test or finalization is authorized
by implementation alone. [Fix and validation checkpoint](design/lock-screen-phase9-resume-input-investigation.md#compatibility-fix-implementation--awaiting-host-validation).

### Phase 9 production acceptance (2026-10-19)

Installed magi-lock 0.1.0-3 passed operator-approved normal dual-output lock and
single suspend/resume acceptance, including correct input and clean display return.
Accepted visuals and native security boundaries remain intact. The bounded
early-key compatibility fix and 37-path final allowlist are documented in the
Phase 9 visual and resume-input checkpoints. Host offline validation is complete;
final post-suspend host health verification passed; repository finalization is authorized.


## 2026-10-23 — Phase 12F visual-first Settings candidate

- Revised roadmap: Settings product design is 12F; application opacity/blur is 12G.
- Fresh `magi-phase12f-design` worktree from accepted `bea9cf9`; interrupted worktree
  inspected and left untouched. Only reviewed Settings refinements carried forward.
- Visual choices should be chosen visually whenever practical. Theme/Icon Pack
  registries drive galleries; exact master roundness remains available behind samples.
- Less UI means fewer persistent mechanics, not fewer capabilities. Whole-item drag,
  keyboard/context actions and one CC Layout replace grips/move rows/Arrange/Expand.
- Scroll changes address input ownership and immediate deltas, not an unexplained
  speed multiplier. A nonblocking handler double-delivered gallery input in tests;
  blocking handlers with explicit ancestor handoff are the verified solution.
- Passive drag hints avoid a Popup intercepting a later drag. Scope remains clear
  through concise shared/individual sections, not repeated implementation prose.
- Schema remains 18; native optical/scroll acceptance is pending. No live integration
  or Phase 12G work. [Audit and review decisions](design/phase12f-settings-product-design.md).

Phase 12F final refinement: common intent precedes precision. Module accent, shared
shape and common appearance choices remain visible; numerical CC tuning stays
reachable through Fine tune. Reset/navigation actions receive a consistent quiet
surface. Clipboard keeps the unencrypted-history warning visible and discloses the
full privacy explanation. Dark/Light filtering, sidebar grouping, compact CC zoom
and return-navigation state are explicitly deferred. No persisted data changes.

Phase 12F final scope decision: click the group to style the group; click an item to
edit its own options. Family styling stays available via a closed contextual disclosure.
Use this distinction only for real families. Workspace pills and Hub modes have no
individual visual state, and no such state is introduced. Family highlights are subtle;
item outlines stronger. Notifications remains preview-plus-controls rather than becoming
another editor. Selection/disclosure remain transient; schema stays 18.

Phase 12F pre-integration decision: Bar is a horizontal editor archetype. Its preview
stays full width above Layout, Appearance and Behaviour controls. CC/Hub retain their
vertical side-by-side composition. Family/item selection and schema 18 are unchanged.


Phase 12F native finalization: the operator accepted the integrated product design,
then requested the original elevated background behind the left Settings navigation.
That semantic background was restored without changing navigation geometry, scrolling
or editor behavior; the operator explicitly confirmed the correction and finalization.
The native review gate covered mouse wheel/touchpad, horizontal galleries, SVG tint,
light theme and editor scope/composition. Schema stays 18; Phase 12G remains deferred.


## Phase 12G audit gate — 2026-10-24

Stop before implementation: shared Hyprland blur strength/passes are not an
application-only setting. The checked config has no layer blur requests, but
runtime isolation cannot be verified with IPC unavailable. Do not claim a
necessary current shell regression or an absence of reversible Hyprland APIs.
No schema bump, runtime rule, bootstrap or generated state is introduced.
A reduced client-only policy preserving operator blur parameters is the safest
review alternative; it requires an explicit scope decision. Named-rule disabling
is supported, but full lifecycle/readback/precedence acceptance remains open.
[Full evidence and alternatives](design/phase12g-window-visuals.md).


## Phase 12G continuation — approved scope; new activation gate

The operator accepted client opacity/blur participation and rejected application
blur strength controls. Implemented isolated Windows presentation, neutral schema
19 and offline service/planner/transaction tests. Fullscreen compositor opacity
is a fixed proposed 100% default, subject to later operator rules; no extra slider.

Rejected repeated named-rule updates after checking RuleWithEffects.hpp: effect
vectors append even though named objects retain position. Corrected the fake model
and removed production shell activation. The production executor now refuses all
apply attempts before subprocess execution. Do not mistake passing fake transaction
tests for compositor capability. Whole-config reconstruction avoids accumulation
but can reset unrelated runtime state; it remains an operator architecture decision.
[Current report and preserved initial audit](design/phase12g-window-visuals.md).


## Phase 12G third architecture decision — 2026-10-24

Selected runtime decoration active/inactive client defaults and one static,
disabled-by-default no-blur rule, toggled through its retained Lua handle. Named
rule effect mutation remains rejected; generated-fragment whole reload is rejected
for routine application. The Lua operator setup requires hyprctl eval/repl APIs,
not legacy keyword writes. Fullscreen stays operator-owned and independently selected.

Baseline ownership persists outside Git, keyed by compositor signature and a
per-config-load UUID. A read-only config.reloaded callback captures configured
opacity defaults before IPC notification, including reloads missed while MAGI is
stopped. Guarded transactions restore exact baseline on disable and prior active
values on failure. No global blur parameters, layer rules, shell tokens or Theme
Orchestrator border ownership change. Fixed no-blur rule is appended after existing
rules; later/higher-priority external overrides retain Hyprland's normal semantics.

Windows UI/schema 19 remain neutral. Production activation is unwired. The exact
bootstrap, source evidence, precedence limits, future App Rules/global blur split
and native gate are in the [current report](design/phase12g-window-visuals.md).

## 2026-10-24 — Phase 13A accepted lock designer decisions

Lock Screen owns presentation; Security continues owning security state. Layout
customization is data-only and cannot change credentials, PAM, native input, lock
ownership, readiness or unlock authority. Current elements form Time, Identity and
Authentication groups; conditional authentication feedback stays together. Presets
initialize one model. The original content flow is a coordinate space preserved for
neutral migration, then materialized into responsive screen anchors on editing.
Editor chrome/input handlers are outside the shared production components. Invalid
layout falls back safely. Desired layout is schema 20; runtime lock state is not a
Settings preference. Architecture and native designer/default/custom acceptance are complete on the
built-in display; physical multi-output review remains deferred. [Details](design/phase13a-lock-screen-designer.md).


## 2026-10-25 — Phase 13B presentation boundaries (accepted)

- Keep native credential, owner, PAM, readiness and request authority unchanged.
- Reuse the Phase 13A registry and responsive host; optional modules never replace it.
- Weather/Media are privacy opt-ins. Auxiliary service failure must hide optional
  content without affecting authentication or acquiring the lock.
- Reuse Weather cadence, Media player selection and artwork cache. Prepare bounded
  thumbnails and semantic fallback icons before locking; do not fetch from lock QML.
- Preserve immutable visual snapshots in this pass; live media refresh would require
  a separate reviewed design, not an unannounced owner change.
- Keep Authentication foremost and contrast-protected against decorative overlap.
- Prepare subject cutouts outside lock. Missing/malformed/unmatched depth is inert.
- New credential styles reveal empty/nonempty state only. Existing Dots is unchanged.
- Additive schema 21 migration preserves the operator's schema-20 custom geometry.

The [implementation record](design/phase13b-lock-modules-effects.md) distinguishes
completed native acceptance from accepted limits: text-only weather, deferred mask
import and acquisition-only media snapshots. Host packaging passed normal checks.
The transient cursor observation cleared without a native owner/input change.

## 2026-10-26 — GUI launch streams outlive launcher components

Keep GIO's desktop-aware dispatch but supply explicit independent standard streams
using its manager-with-fds API. A successful helper exit is not proof that inherited
pipes are safe for later application logging. Retain helper result/history/error
handling; discard app console output through `/dev/null`. Avoid application-specific
fixes and shell command strings. Tests must write after UI teardown, shell reload
and shell exit, including a delayed write beyond two minutes.

## 2026-10-26 — System Tray ownership rules (Phase 14A accepted)

Application tray icons are application-owned; shell semantic icons use MAGI packs.
Runtime tray items are not Settings state. One shared tray model feeds all Bar
presentations. Application-provided menus remain native through Quickshell. No
Mullvad-specific integration or direct VPN control is permitted. Tray and launcher
are separate subsystems. Defaults are Available only and main-output only. The
operator accepted native integration and deliberately placed Tray in the right status region. Native menus
require root UseQApplication at process startup. Physical multi-output acceptance
is deferred; there is no per-app persistence or application-specific workaround.
[Review record](design/phase14a-system-tray.md).

## Phase15 — consolidation and responsive Settings measurement

Persistent source/docs/tests live in dotfiles; completed phase worktrees are removed
after acceptance, commit/push, synchronization and content reconciliation. Runtime
stores remain XDG state/data/cache. Historical migration support remains supported
from absent/version0 input through schema22; old migrations are not dead code.

The strict regression runner preserves failures even after misleading success
markers. Historical tests now protect current enduring invariants rather than
obsolete UI ownership. Environment limits require specific independent evidence.

Profile's long-text first-frame warning was a production measurement cycle:
SettingsRow selected columns from its own provisional width, while those columns
changed its field-size hints. The row now reads parent available width. Final field
sizes and accepted layout are unchanged; no warning suppression or delay was added.

TTY login remains accepted. Greeter is excluded from the current active roadmap.
No new feature is part of this consolidation.

## Terminal visuals — guarded next-launch colour integration

CAVA's named-theme reference is not optional, and its live-config watcher does not
watch that theme file. Use a guarded launch snapshot instead of committing a fragile
reference or adding polling/signals. ascii-splash 0.6.1 only accepts fixed built-ins;
map semantic accent hue and saturation honestly rather than inventing custom support.
Both consume Theme Orchestrator generations and preserve user behavior configuration.
[Audit, rejected alternatives and validation](review/terminal-visuals.md).

## Terminal fetch — ANSI geometry with stationary system information

Use a small standard-library Python consumer for a rotating wireframe and fixed
NERV wordmark. Fastfetch owns its configured system data and runs only once; the
wrapper resolves cursor-based key padding before composing it beside the artwork.
Read the existing MAGI palette; do not add a theme target or generated-state writer.
Default animation is bounded, with static/narrow/no-colour fallbacks and PTY cleanup
coverage. The operator accepted the wider wordmark, centred information and first-key preservation, and authorized guarded Ghostty startup.


## Daily-use media and status styling — 2026-10-29

See [the bounded review record](review/daily-use-polish.md) for Quickshell 0.3.2
position-refresh evidence, operator-provided Zen MPRIS snapshots, sparse item colour
and shade ownership, centered Battery regions and schema-22 compatibility. Native
review and the remaining browser reporting limitation are recorded explicitly.


Expanded status-header follow-up: one shared semantic foreground and optional shade
now separate the expanded menu header from custom Bar ink, including Battery text.
See [diagnosis and validation](review/daily-use-polish.md#expanded-status-header-follow-up--2026-10-29).

## 2026-10-30 — lock composition and fingerprint candidate

Add Split Corners without replacing saved Custom state. Reserve Caps, error and biometric geometry. Reuse fprintd-owned enrollment and an asynchronous private native verifier; keep PAM independent and route accepted matches through Controller. Native pointer confirmation retains systemctl/logind inhibitor authority. [Evidence and pending gates](review/lock-fingerprint-production.md).


Lock follow-up acceptance (2026-10-30): installed 0.1.0-10 passed the final
composition, 2× sharpness, stable status geometry, arrow cursor, changing song title,
fingerprint/password and suspend/resume review. Visible glyph metrics avoid the
native first-frame baseline issue. Fprintd/PAM/controller authority is preserved;
QML remains presentation-only. Physical external-monitor acceptance is deferred.
See [final source and validation record](review/lock-fingerprint-production.md).

## 2026-10-30 — Curated lock themes, retained internal designer

Use the existing preset/effects structures for six declarative compositions. Keep
schema 22, metadata-only corner recognition and legacy/unknown data preservation.
Retain the freeform designer behind `MAGI_LOCK_DESIGNER=1`; normal Settings exposes
a lightweight gallery and one read-only renderer. See [candidate review](review/lock-screen-themes.md).


## Hyprland 0.57 compatibility candidate

The [adapter audit and native acceptance gate](review/hyprland-057.md) records the bounded
0.56–0.57 Lua border API policy, verified runtime readback, generated-state status
and unchanged XDG/bootstrap ownership. Native host acceptance passed with exact border readback and Nord restoration;
The operator approved closeout. Settings schema stays 22.

## 2026-11-09 — Native Bar artwork, original asset retained

Choose generic Custom Image over an asset-specific module. Use the existing Bar
model, AssetManager and Settings store. Retain original GIF bytes and crop the QML
viewport to the alpha union over every frame, avoiding palette/timing/disposal loss.
Artwork is separate from semantic icons, pill styling and painted pill blur regions.
Defaults leave existing placements unchanged; first-use configuration follows Date.
See [review, API evidence and validation](review/bar-custom-image.md).

## Control Centre decorative image

Reuse the full-output combined Bar host, shared measured asset importer and native
Image/AnimatedImage renderers. Gate reveal on the existing interactive phase, shrink/hide
on narrow outputs, keep schema 22 through additive defaults, and default off.
Do not move the panel or enlarge blur/input ownership for artwork. Details and
operator acceptance: [review](review/controlcentre-image.md).

## 2026-11-10 — transient Hub ownership and Settings presentation

Replace visibility-long Exclusive focus with popup-style dismissal. Use the installed
Qt 6.12 in-window FileDialog with an explicit parent to avoid unattached chooser
windows. Share card styling through SettingsSection and opt out for nested groups. See [review and API evidence](review/focus-picker-settings.md).

## 2026-11-10 — quieter Appearance, roundness decisions deferred

Keep active theme among a stable responsive registry subset and place expansion
below the cards. Application identity/disclosure and follow toggle are independent;
healthy details stay expanded-only, failures remain discoverable. Remove only the
primary roundness presets now. Inventory every numeric role before offering A/B/C
consolidation choices; preserve saved numbers/null inheritance. No option is selected
or implemented. See [evidence and review gate](review/appearance-roundness.md).

## 2026-11-10 — Roundness Option A, no geometry consolidation

Following accepted/pushed Appearance `fa40a70`, the operator selected UI
centralization only. Retain all twelve fields, nullable values, defaults and range
semantics. Keep Global visible and group ten specialized multipliers plus the
pixel-valued header control beneath disclosures. Preserve broad component resets
and local shape styles. Compare identical production consumers against `fa40a70`
using private test documents; leave native GPU/lock review explicit. No B/C,
inheritance redesign, schema bump or migration. Commit/push remain separate gates.
See [implementation evidence](review/roundness-centralization.md).

## 2026-11-10 — revise roundness ownership after native product review

Do not commit the centralized Option A UI. Its geometry proof remains useful, but
feature-specific controls belong with their features. Hide master from Settings
without deleting its active fallback behavior; expose only surface on Appearance.
Use checked inheritance switches with the real saved-base parent, not invented
surface/primary relationships. Workspace already inherits barPill, so one Bar slider
needs no normalization. Retain the shared action editor temporarily under CC pending
its focused ownership audit; retain the independent slider role there too. All
fields/defaults/current values, styles, masks and schema stay unchanged. Guarded
rollback restored production before revision. [Review](review/roundness-feature-ownership.md).

## 2026-11-11 — Keep preference semantics while simplifying Settings (accepted)

The separate [Settings refinement review](review/settings-refinement.md) records the
contextual Bar page, refresh-on-visit Wallpaper library, authoritative shared-surface
editor and shared Control Centre layout geometry. Suspend uses the existing confirmed
action route. Schema/defaults/migrations and saved operator values are unchanged.
The operator accepted the revised live UI and approved committing on 2026-11-11.
Acceptance is operator-reported; no complete six-case helper receipt or real Suspend
execution is claimed. Push remains subject to separate approval.

## Control Centre Settings workflow, pass 1 accepted (2026-11-11)

The accepted `87b21fd` baseline is preserved. One retained page replaces the CC
Layout/Appearance tabs: real-geometry preview and Reset composition on the left,
Available controls → contextual inspector → Global controls → Roundness → Decoration
on the right (stacked on narrow windows). Existing keyed reorder boards adapt to
preview section bounds and the catalogue card; existing placement writers remain
authoritative. Runtime Control Centre is not editable. Schema22 and values are
unchanged. The operator accepted the live refinements and authorized one focused
commit; push is separate. [Ownership and acceptance](review/controlcentre-settings-workflow.md).

## 2026-11-11 — Control Centre pass 2 and the approved roundness default

Candidate from synchronized `93ef0da`. Appearance surface now owns generic shared
UI; the action editor is removed and its field is compatibility-only. Feature
geometry, native lock masks, artwork and schema 22 remain unchanged. CC Settings
uses a fixed preview, separate inspector scroll owner and panel-first fit, plus a
semantic shared subheading. See [review and complete consumer map](review/controlcentre-settings-pass2.md).
Native acceptance/commit approval remain pending; no Pass 3.

## Control Centre Settings hierarchy — Pass 3 candidate (2026-11-11)

The inspector now orders Available controls, conditional selected inspector,
Colours (Background/Border subheadings), Status Items, Roundness and Decorative
image. The Global controls wrapper is removed. Shared SettingsInfo provides
semantic hover/focus/click help without persistence; optional infoText is supported
by existing cards, subheadings and roundness labels. Short labels plus contextual
help are the preferred future Settings pattern, without a cross-page migration.
Existing status fields still style the expanded shared status header; border
colour/width still apply across menus. No runtime, geometry, field or schema change.
See [Pass 3 ownership, evidence and review gate](review/controlcentre-settings-pass3.md).

## 2026-12-18 — Retire ascii-splash

Remove the optional adapter, built-in palette approximation and launch function.
Keep CAVA's existing next-launch contract. The two targets recorded the same Bash
block. Under the ownership lock, validate the old receipts and source identity,
detach the retired target and refresh only the CAVA bootstrap record against the
shorter canonical block. Retire only manifest-verified, journal-listed output and
the corresponding activation entries. Preserve user preferences and unrelated
generations. No Settings migration or replacement application enrollment.

## Settings image picker lifetime

2026-12-21, Quickshell 0.3.2-1.1 and Qt 6.12.1. The crash report and local
core agree on an invalid virtual call in `QQuickPlatformFileDialog::selectFile`
during `onShow`, before import. The installed build passed its Qt compatibility
check. An isolated QtQuick [FileDialog](https://doc.qt.io/qt-6/qml-qtquick-dialogs-filedialog.html)
with `Popup.Item` reproduced SIGSEGV when reused across destroyed windows,
including after Cancel. Its internal popup died with the old window while the
retained platform helper survived. Reopening on the same window worked.
The crash log records Hub layer changes but lacks an object destruction trace.

Parent the dialog to its actual window and keep one reusable chooser there.
Recreating it on each click accumulated hidden Qt popups until window teardown.
The singleton keeps the last folder, errors and request ID. Accepted imports
survive page closure and only a matching result updates the latest Bar or
Control Centre descriptor. Profile and icon-pack selectors have separate owners.
The existing [asset and rendering contract](review/bar-custom-image.md) stands.
