# Mac mini instructions

- Treat the installed OmniWM v0.9.0 API definitions and bundled widget source as the baseline for this configuration.
- Keep desktop changes in the user-owned `omniwm` package. Reuse the `magi` theme roles and shared tokens when adding shell components. Leave the bundled default shell, generated definitions, runtime state, and private recovery material outside Git.
- Keep the eight baseline files individually linked with Stow. Use a dry run with `--no-folding` to inspect a link change. Review `settings.luau` and its symlink after writing settings in the GUI.
- Validate changes with the available IPC queries and exercise affected controls on the desktop. Treat a running app and a registered login item as separate checks. Keep Linux configuration and unrelated Mac packages outside desktop-specific changes.
