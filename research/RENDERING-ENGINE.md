# Rendering engine

> Historical note: this report describes the prior canvas renderer. Current product rendering uses Quickshell's QML `Canvas` inside the anchored panel; see [current architecture](../docs/ARCHITECTURE.md).

## Choice

GTK 3 provides a Linux desktop window; WebKitGTK 4.1 draws a local HTML/CSS UI; Canvas 2D draws rope, stylized beads and original generic symbols. This stack builds using the host's already-installed development libraries. Tauri 2/wgpu/Skia were not built or benchmarked, and there was no basis to claim they are required for the current 2D view.

## Pipeline

The simulation updates at fixed 240 Hz with render-rate decoupling. Canvas is scaled for device pixel ratio up to 2. A frame is requested while moving and the animation loop sleeps when settled or outside Library. Text/UI are rendered by WebKit. Custom image content is local and clipped to the charm surface.

## Limitations

No transparent global overlay, cross-window input pass-through, always-on-desktop placement, GPU reset recovery, display routing, fullscreen detection, or compositor-specific layer protocol is implemented. Native app startup could not be visually tested because the tool execution context cannot open the display. Chromium headless screenshot attempt also failed due crashpad sandbox denial. No performance benchmark is claimed.
