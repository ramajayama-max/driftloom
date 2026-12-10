# Architecture

Driftloom runs inside Omarchy's existing long-lived Quickshell process. The repository root manifest exposes one `bar-widget`; its widget draws a theme-aware glyph using Omarchy `WidgetButton` and hosts an anchored `KeyboardPanel` popup.

```mermaid
flowchart LR
  OM[Omarchy shell / Quickshell] --> M[manifest.json]
  M --> W[BarWidget.qml]
  W --> B[WidgetButton: selected charm glyph]
  W --> P[Panel.qml]
  P --> K[KeyboardPanel and PanelKeyCatcher]
  P --> C[Canvas and 20 segment Verlet rope]
  P --> L[Charm search / favorites / recent / rope / pause controls]
  L --> S[Omarchy bar entry settings]
  S --> W
```

## Lifecycle

Omarchy discovers the root manifest when adding the Git repository. Its shell mounts the widget when enabled, routes open/close/toggle IPC to the widget, and removes its bar entry when disabled. The widget's loader constructs its controller panel; Omarchy's `KeyboardPanel` loads panel content on opening. A root-scoped 16 ms QML timer runs only while the panel is open and the rope is moving. No separate Driftloom process or service exists.

## Simulation

The popup owns its in-memory rope state. It pins the first point, applies damped Verlet integration and gravity at a fixed 120 Hz step, then satisfies segment-length constraints in eight passes. Input updates the final point; release leaves a bounded pointer-derived velocity for a toss. Animation stops when motion settles. Settings persist as fields in the widget's Omarchy bar entry via the host's inline update API; transient rope positions are not persisted.

## Compatibility boundary

The widget uses the installed Omarchy Quickshell plugin API. It does not implement Waybar, start a GTK/WebKit application, use Hyprland IPC, modify shell configuration files directly, or alter other widgets. Live QML behavior remains to be tested in Omarchy.
