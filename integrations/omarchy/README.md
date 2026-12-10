# Omarchy plugin source

The installable plugin is the repository-root manifest and the QML entry points in `plugin/`. Omarchy's Git installer clones the whole repository and validates `manifest.json` at its root. The widget runs in the existing Quickshell process and needs no launcher, helper, daemon, native package, or Flatpak.

See [the Omarchy plugin guide](../../docs/OMARCHY-PLUGIN.md) and [installation notes](../../docs/INSTALLATION.md). Do not copy this subdirectory manually; install from the future published Git repository URL with Omarchy's plugin command.
