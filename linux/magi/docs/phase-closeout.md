# Development and phase closeout

`~/dotfiles` is the persistent production source. Isolate only when useful.
For Codex desktop worktrees use `~/.codex/worktrees/<name>/dotfiles` and attach
the checkout to the existing project conversation. Never use a checkout as an archive.

Before changing production, verify baseline/tracking synchronization and an empty
index. Snapshot dirty/untracked operator state, including Settings, local Hyprland,
application configs, icon artwork and symlink targets. Never normalize it implicitly.
Reuse accepted evidence while it applies. Keep approvals tied to their original
scope. Historical approvals do not authorise new work.

For documentation-only edits, check links, commands, scope, diff and Git status.
For release or implementation closeout, apply the relevant steps below.

- Run affected checks, then the canonical full matrix; distinguish PASS, genuine
  FAIL, specific ENVIRONMENT and intentional SKIPPED. Never trust a success marker
  after internal failures. Complete required native acceptance.
- Update current architecture, decisions, testing, roadmap and debt documentation;
  retain historical phase evidence without presenting it as current instructions.
- Build native components from clean source when affected; do not install/redeploy
  merely to test. Preserve security and service-ownership boundaries.
- Calculate exact A/M/D inventory; stage only an explicit allowlist. Never `git add .`
  or `git add -A`. Inspect cached check, names and stat. Exclude Settings and unrelated
  operator edits, including mixed-file Hyprland changes.
- Commit, access remotes or push only as separately authorised. Before an approved
  push check divergence and the exact outgoing commits. Never force push.
  Verify synchronization afterwards. Preserve intentional local divergence.
- Before approved worktree removal, verify accepted work is committed, pushed and
  synchronized. Prove HEAD merged, reconcile dirty, ignored and untracked files
  and check active services and persistent references. Use Git worktree removal.
  Preview stale metadata reconciliation separately. Never infer permission to
  prune, force removal or delete branches from completion of a phase.
- Remove safe temporary test/package/build roots after jobs finish. Preserve current
  runtime/rollback state and evidence needed for unresolved findings. Do not use
  home archives or blanket cache cleanup.

A fresh session should read current canonical docs, then the relevant historical
record. Do not resurrect old whole files or run old native helper commands merely
because a phase document mentions them.
