# Installation

The root `manifest.json` and QML entry point form one Omarchy shell plugin. Omarchy's `plugin add` command clones a Git repository into the user plugin directory and validates the repository root; no manual file copy or system package is required.

The installed Omarchy CLI confirms these commands and arguments:

```sh
omarchy plugin install https://github.com/ramajayama-max/driftloom.git --enable
omarchy plugin enable driftloom.desktop --section right
omarchy plugin disable driftloom.desktop
omarchy plugin remove driftloom.desktop
```

The first command is interactive and lets you choose a bar section after cloning; choose `right` or another preferred position. The second command is an alternative explicit placement. Omarchy also accepts `omarchy plugin install` as an alias for `add`.

The repository URL above was supplied by the owner. DNS resolution and GitHub API access fail from the current environment, so the remote's current contents/default branch could not be independently checked. Do not run these commands against this workspace's local path; the plugin is deliberately uninstalled and inactive.

Disabling removes the widget from the active bar but leaves its Git-managed plugin files installed. Removing a Git-managed plugin disables it first if enabled, which removes its bar layout entry, then deletes its cloned plugin directory. It does not install/remove Driftloom packages or touch Hyprland configuration. Preferences stored in the bar entry are removed when the widget is disabled; export or note those settings first if you want to preserve them across a later reinstall.
