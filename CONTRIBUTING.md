# Contributing

Driftloom is an Omarchy Quickshell plugin. Keep changes inside the plugin's own source and avoid edits to Omarchy system files, user configuration, or unrelated bar widgets. Preserve the project identity and do not reuse Hangly code, branding, artwork, or catalog assets.

Before submitting changes, run `omarchy plugin validate .`, `npm run check`, and `npm test`. Test QML lifecycle and interaction in a disposable Omarchy session before claiming runtime compatibility. Report static validation separately from live-shell tests.

Do not add a standalone application, Flatpak, or system-monitor functionality to the product. Avoid network access and subprocesses unless a verified user-facing need requires them.
