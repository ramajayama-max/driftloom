# Troubleshooting

## Plugin is not in the bar

Confirm that `omarchy plugin add` completed and that the plugin is enabled with `omarchy plugin enable driftloom.desktop --section right`. Omarchy's plugin catalog and `omarchy plugin list` can show whether it was discovered and enabled. Do not edit unrelated `shell.json` entries to troubleshoot.

## Popup does not open

Confirm the Omarchy shell is running and the plugin is enabled. The plugin uses the installed Quickshell `BarWidget`, `KeyboardPanel`, `Panel`, and `PanelKeyCatcher` APIs. Capture the shell's own logs and report the exact QML error; QML was not compiled in the development session.

## Plugin validation fails

Run `omarchy plugin validate .` from the repository root. Omarchy's Git installer validates the cloned repository root, so the manifest must remain at the root and its entry point path must stay valid.

## Repository URL is missing

The owner supplied `https://github.com/ramajayama-max/driftloom.git`. The local repository is initialized on `main` with that URL as `origin`, but GitHub DNS/API access failed from this environment and the saved `gh` token is invalid. Restore network access, authenticate with `gh auth login -h github.com`, verify the remote state with `git ls-remote --symref origin HEAD refs/heads/main`, then push with `git push -u origin main` only if the destination state is appropriate.
