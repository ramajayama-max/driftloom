# Omarchy integration

Driftloom is a third-party community plugin, not an official Omarchy component. It follows the installed Omarchy 4.6.0 shell contract. The bar is a Quickshell implementation, not Waybar. Third-party widgets are Git-managed plugins with a root `manifest.json`, `kinds: ["bar-widget"]`, and a `barWidget` entry point. The manifest points to [BarWidget.qml](../integrations/omarchy/plugin/BarWidget.qml); it presents a compact glyph through `WidgetButton` and implements the open/close/opened lifecycle used by the bar. Its popup uses Omarchy's `Panel`, `KeyboardPanel`, and `PanelKeyCatcher` components.

The installed CLI reports these command forms:

```sh
omarchy plugin install https://github.com/ramajayama-max/driftloom.git --enable
omarchy plugin enable driftloom.desktop --section right
omarchy plugin disable driftloom.desktop
omarchy plugin remove driftloom.desktop
```

`omarchy plugin install` aliases `add`. The command clones the repository root, validates its root manifest, and asks interactively for bar placement when enabled from a terminal. The default section is `right`. The repository URL was supplied by the owner; DNS and GitHub API access failed from this environment, so its remote contents were not verified. Root manifest validation succeeds locally; the plugin itself was not installed or enabled.

## Behavior

- Twelve original glyph charms appear in a six-column picker.
- Search, favorites, and recent selections stay in the widget's settings.
- The 20-segment rope uses fixed-step Verlet integration, gravity, damping and repeated distance constraints.
- Pointer dragging moves the charm; release carries pointer velocity into the simulation for a toss.
- Five rope colors and pause state are saved to the widget's own bar entry through `bar.shell.updateEntryInline`.
- The top bar shows the selected charm glyph and opens the panel on click. A `ShellIpc` target supports Omarchy's open/close/toggle lifecycle.
- Animation is driven by a 16 ms timer only while the panel is open and stops when the rope settles or is paused.

## Hangly feature fit

| Capability | Driftloom status | Notes |
|---|---|---|
| Charm library | Implemented, fixed catalog | Twelve original glyph charms are defined in `BarWidget.qml`; contributors can extend the source list, but users cannot load plugins or add catalog entries at runtime. |
| Search | Implemented | Filters charm labels in the popup. |
| Favorites | Implemented | Add/remove from the charm cards and filter to favorites. |
| Recents | Implemented | Up to eight recent selections persist in the widget settings. |
| Rope / physics | Implemented | 20-segment Verlet, fixed 120 Hz steps, gravity, damping and eight constraint passes. |
| Drag / toss | Implemented | Endpoint drag with bounded pointer-derived release velocity. |
| Rope styles | Implemented | Linen, gold, berry, sea and night. |
| Pause / preferences | Implemented | Pause state and choices are written through Omarchy's inline bar-entry settings API. |
| Custom charm images | Deferred | A file chooser, image validation, scaling and safe persistence have not been implemented in this plugin. |
| Multi-charm stacks | Deferred | Current panel models one active charm; a stack would require separate attachment and interaction design. |
| Sound | Deferred / reference unknown | No sound controls or playback are implemented; available Hangly materials did not establish enough sound behavior to recreate. |
| Desktop overlay | Adapted | Hangly's Windows desktop overlay is replaced by an anchored Omarchy popup. Driftloom does not create a global desktop surface. |

No external process, network access, startup entry, keybinding or direct user configuration file edit is needed. The plugin is Quickshell/Omarchy-specific and is not a Waybar module.

### Popup verification

The installed preview script selects offscreen mode because `hyprctl monitors -j` cannot reach a Hyprland socket in this execution environment. Its own documentation says offscreen rendering cannot load popup widgets that require layer shell. `KeyboardPanel` is a `PanelWindow` using `Quickshell.Wayland` `WlrLayershell`, so the preview reports `Type KeyboardPanel unavailable`; the same happened with Omarchy's built-in Clock. This is a preview-environment limitation, not proof the popup works.

To probe the actual Driftloom QML component without changing the live bar, `tests/quickshell-smoke.sh` starts a temporary Quickshell process and substitutes only a test `KeyboardPanel` host. It passed the widget/panel logic checks. Real `PanelWindow` placement, actual bar compositor coordinates, outside-click dismissal and physical pointer interaction remain unverified until an isolated Hyprland/Quickshell session is available.

## Removal

Run `omarchy plugin disable driftloom.desktop` to remove its bar entry but keep the plugin files, or `omarchy plugin remove driftloom.desktop` to remove the Git clone. Installed Omarchy source shows that disabling a bar widget removes its layout entry and removing an enabled Git-managed plugin disables it before deleting the clone. Preferences stored in that layout entry are removed when disabled; save them separately if you want them across a later reinstall. The lifecycle has not been executed on the host.
