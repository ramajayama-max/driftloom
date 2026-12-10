# Driftloom

Driftloom is a third-party community plugin for the Omarchy top bar; it is not an official Omarchy component. Click its symbol to open a Quickshell panel, search and favorite twelve original charms, drag and toss the charm on a Verlet rope, choose a rope color, or pause the motion. Charm, favorite, recent, rope, and pause preferences are stored in the bar widget's own `shell.json` entry. The plugin starts no helper process and makes no network requests.

Driftloom is an independent project inspired by the documented interaction concepts in Hangly. It does not include Hangly source code, artwork, branding, or catalog assets. The earlier GTK desktop prototype and its Arch/Flatpak packaging have been removed from the product; this repository now ships the Omarchy plugin only. Research reports remain under `research/`.

## Configuration

| Setting | Value | Status |
|---|---|---|
| Application name | `Driftloom` | Selected |
| Omarchy plugin ID | `driftloom.desktop` | Stable local ID; no publisher namespace required by installed Omarchy schema |
| Version | `0.2.0` | Current plugin version |
| Plugin manifest | `./manifest.json` | Root-level for Git installation |
| Source repository URL | `https://github.com/ramajayama-max/driftloom.git` | Supplied by the repository owner; not reachable for verification from this environment |

## Omarchy integration

The installed Omarchy 4.6 shell uses Quickshell and provides first-party `BarWidget`, `WidgetButton`, `Panel`, and `KeyboardPanel` components. The plugin is a `bar-widget` entry with its own anchored popup; it does not replace the bar or edit unrelated modules. See [Omarchy integration](docs/OMARCHY-PLUGIN.md) and [architecture](docs/ARCHITECTURE.md).

![Quickshell rendered bar glyph preview; popup is not shown](docs/screenshots/topbar-glyph-preview.png)

This preview is genuine Quickshell output of the widget at bar size. The preview runner had to use its offscreen mode because no Hyprland socket was reachable; that mode cannot instantiate Omarchy's layer-shell popup. The popup was separately loaded and its interaction logic exercised in the isolated Quickshell smoke test below, using a test-only popup host.

## Requirements

- Omarchy's Quickshell shell and third-party plugin support. The manifest/API was checked against installed Omarchy 4.6.0; other versions are not yet verified.
- A Git repository URL containing the root `manifest.json` for installation.
- For development checks: Node.js and the installed Omarchy/Quickshell files. The isolated QML smoke test creates its own temporary config and runtime directory.

The installed CLI confirms this Git workflow:

```sh
omarchy plugin install https://github.com/ramajayama-max/driftloom.git --enable
```

`omarchy plugin install` is an alias for `add`. In an interactive terminal Omarchy asks where to place the widget; choose `right` or another bar section. This is the repository URL supplied for the project; no claim is made that this workspace has pushed to it. The plugin has not been installed or enabled here.

## Development and checks

No dependencies were installed for this change. Validate the manifest and run local checks with tools already present:

```sh
omarchy plugin validate .
npm run check
npm test
```

`npm test` includes an offscreen Quickshell run of the actual bar widget and panel with only `KeyboardPanel` replaced by a test stub. It checks open/close routing, anchor ownership, settings writes, library filters, persistence across widget reconstruction, rope movement/toss, pause and rope rendering. This does not verify real layer-shell positioning or physical pointer delivery. See [testing](docs/TESTING.md) for results and limits.

## Lifecycle commands

After installation, use Omarchy's commands:

```sh
omarchy plugin enable driftloom.desktop --section right
omarchy plugin disable driftloom.desktop
omarchy plugin remove driftloom.desktop
```

Disabling removes the widget's bar entry but keeps its plugin files; removing it also deletes the Git-managed plugin directory. Omarchy's installed lifecycle implementation removes the widget settings with its bar entry. Save preferences separately if you want to preserve them across disable/reinstall.

## Project files

- `manifest.json`: Omarchy Git plugin manifest at repository root.
- `integrations/omarchy/plugin/BarWidget.qml`: compact top-bar glyph and plugin IPC lifecycle.
- `integrations/omarchy/plugin/Panel.qml`: charm picker, rope simulation, controls and persistence.
- `research/`: Hangly source, installer and behavior research; some findings remain unknown.
- `tests/`: physics and plugin structure checks.

## Known limitations

- This plugin requires the Omarchy Quickshell plugin host (developed against installed Omarchy 4.6.0) and is not a generic Waybar widget.
- The panel includes original symbol charms, search and favorites; custom image import, multi-charm stacks, sound, tray behavior and Hangly's Windows desktop overlay are not part of this compact bar plugin.
- Theme and display behavior have not been visually tested in a running Omarchy shell during this session.
- The local project has been initialized on `main` with the supplied GitHub URL as `origin`. GitHub DNS is unavailable in this environment and the saved `gh` token is invalid, so remote verification and push remain blocked.

See [CHANGELOG.md](CHANGELOG.md), [development](docs/DEVELOPMENT.md), and [testing](docs/TESTING.md).
