# Dotfiles development

This repository contains configurations for multiple platforms and machines. Respect platform-specific ownership, deployment mechanisms and security boundaries. Keep changes within the authorised scope.

## MAGI and T15g desktop integrations

Before investigating, modifying or validating MAGI or its T15g desktop integrations, read and follow `linux/magi/AGENTS.md` and the current canonical documentation it requires.

Preserve existing deployment relationships, operator-owned settings, generated state and security boundaries. The nested file governs MAGI work even when starting at the repository root.

## Stow and review

Use [the Linux guide](linux/README.md) for T15g packages. Simulate the exact
Stow operation with `--simulate --verbose` before an approved deployment.
Preserve link targets, the ChatGPT desktop override and Xfconf-owned Thunar
preferences. Stage only the intended paths or hunks. Keep machine-specific
changes separate from MAGI source changes.
