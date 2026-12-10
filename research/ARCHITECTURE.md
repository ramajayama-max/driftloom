# Architecture

> Historical note: the GTK/WebKit architecture below documented the earlier desktop prototype. That prototype was removed from the product in v0.2.0. The current architecture is the Omarchy Quickshell plugin documented in [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md).

## Decision record: native wrapper

**Decision:** GTK 3 + WebKitGTK 4.1 with plain JavaScript and canvas for the first functioning implementation. Keep the UI assets local and use GTK only for desktop windowing.

**Reason:** Tauri 2 / React / Vite were the preferred direction, but their build dependencies are not cached and shell DNS is unavailable. GTK/WebKit headers and pkg-config files are already present, so this stack builds locally without installing dependencies. This is an implementation constraint, not a claim that GTK is superior to Tauri.

**Consequences:** small native launcher, no npm package tree, offline local assets, OS browser engine. The current window is not a global desktop overlay and does not request global click-through/input suppression.

## Modules

```mermaid
flowchart LR
  GTK[GTK window wrapper] --> WEB[WebKitGTK local view]
  WEB --> UI[HTML/CSS interface]
  UI --> STATE[Local state and catalog]
  UI --> PHYS[JavaScript Verlet simulation]
  PHYS --> CANVAS[Canvas renderer]
  STATE --> STORE[WebKit localStorage in XDG_DATA_HOME/driftloom]
  FILE[User-selected image] --> ASSET[Local custom item store]
  ASSET --> STORE
  OM[Optional Omarchy bar widget] --> LAUNCH[Native/Flatpak detector]
  LAUNCH --> GTK
```

## Lifecycle

```mermaid
sequenceDiagram
  participant D as Desktop entry / user
  participant G as GTK wrapper
  participant W as WebKitGTK
  participant A as Driftloom UI
  D->>G: launch driftloom
  G->>W: create local view
  G->>A: load /usr/share/driftloom/ui/index.html
  A->>A: load local settings and catalog
  A->>A: simulate at 240 Hz while moving
  A->>A: sleep canvas loop when settled
  A->>W: persist settings/custom images
  D->>G: close window
```

## Overlay lifecycle / rendering / data flow

```mermaid
flowchart TD
  P[Pointer drag/toss] --> S[Fixed-step simulation accumulator]
  S --> V[20 Verlet segments]
  V --> C[8-pass distance constraints]
  C --> R[Canvas rope + original charm symbol]
  R --> H{moving?}
  H -- yes --> S
  H -- no --> Z[sleep until interaction/settings change]
  U[Search/favorite/recent/settings] --> L[localStorage]
  I[File picker] --> VLD[image MIME/size validation]
  VLD --> L
  L --> U
```

Global desktop overlay behavior is intentionally not emulated inside this window; Wayland/Hyprland support remains a tested limitation, not an assumption.
