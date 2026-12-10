# Development

The top-bar plugin is QML interpreted by the Omarchy Quickshell host. The plugin entry point lives at `integrations/omarchy/plugin/BarWidget.qml`; its popup and interactive rope are in `Panel.qml`. The repository-root `manifest.json` is required because Omarchy clones and validates the repository root.

The standalone GTK desktop experiment and Arch/Flatpak packaging from the earlier prototype have been removed from the product. The original JavaScript physics module remains only for a regression test; the top-bar widget has a small QML-native fixed-step port.

Run the checks with the current Node and Omarchy tools:

```sh
omarchy plugin validate .
npm run check
npm test
```

For meaningful UI verification, use a disposable Omarchy/Quickshell session and exercise the widget without changing the primary user's bar. The local repository is initialized on `main` with the owner-supplied GitHub URL as `origin`. Remote access is currently blocked by GitHub DNS failure; the saved `gh` token is also invalid.
