# Behavior matrix

> Status update: Hangly evidence remains research; prior Driftloom desktop status in the matrix is historical. The current plugin's implemented and untested behavior is tracked in [docs/TESTING.md](../docs/TESTING.md).

| Area | Hangly evidence / confidence | Linux compatibility and Driftloom status |
|---|---|---|
| 1. Overlay/window lifecycle | **Verified documentation:** transparent overlay; app/core split; recovery types in app assembly. No runtime trace. | Driftloom is a regular GTK window. Global desktop overlay lifecycle deferred. |
| 2. Transparency | **Verified documentation:** transparent window, Windows overlay. | GTK view itself is not a transparent compositor-layer desktop ornament. |
| 3. Click-through | **Verified documentation:** click-through outside charm. | Not implemented. Wayland does not offer a generic portable way to create a global input-transparent topmost desktop window. |
| 4. Rope simulation | **Verified documentation:** 20-segment Verlet at fixed 240 Hz; assembly contains RopeSimulation. | Implemented fixed step, 20 segments, Verlet, 8 constraints passes. |
| 5. Gravity/damping/collisions | **Verified documentation:** nine rope styles carry distinct physics, charm weights and collision fixes mentioned in changelog. Exact solver coefficients unavailable. | Gravity/damping/segment constraints implemented; no charm-to-charm collision solver. |
| 6. Charm positioning | **Verified artifact:** `CharmAnchors.json` version 1, tolerance 0.005; source/docs describe artwork anchors and ring attachment. | Uses generic centered hook point; does not use upstream data. |
| 7. Multiple objects | **Verified documentation:** up to three charms in order, per-charm weight, top charm only wears beads. | Three IDs can be stacked; simulation treats stack as one endpoint. |
| 8. Multiple ropes | **Verified documentation:** nine rope styles. | Five original appearances. Per-style physics tuned only for visual feel, not reference parity. |
| 9. Object library | **Verified documentation:** 161 charms/21 collections in public source state. | Twelve original generic symbols; no upstream art/catalog. |
| 10. Search/favorites/recents | **Verified documentation:** README/changelog; keyboard shortcut list. | Implemented for local built-ins/custom items and favorites, recents. |
| 11. Custom creation | **Verified documentation:** Creator Studio and custom charm flow. | Image import/name/add/delete implemented; no crop, subject detection, weight customization, or preview editor. |
| 12. Image import | **Verified docs:** PNG/JPEG/WebP/HEIC, drag/drop, paste. | File picker supports image MIME types and 250 KB cap; drag/drop/paste not implemented. |
| 13. SVG/vector | **Conflicting evidence:** README says SVG; 2.3.0 changelog says SVG imports were removed. | SVG file can be selected as an image, but no sanitizer/import pipeline. Treat arbitrary SVG import as a security/compatibility limitation. |
| 14. Subject extraction | **Verified documentation:** local ONNX/DirectML subject model in Creator Studio. | Not implemented. |
| 15. Animation/effects | **Verified documentation:** swing, glow, timed profiles and entrance. | Rope swing implemented; no glow/time-of-day/entry sequence. Canvas loop sleeps after settling. |
| 16. Sound | **Verified docs:** material-based charm sounds, volume setting; assembly has sound synthesizer. | Not implemented. |
| 17. Time-dependent behavior | **Verified changelog:** profiles switch morning/afternoon/night and respond to clock/wake. | Not implemented. |
| 18. Pointer interaction | **Verified docs:** drag, throw, mouse-reactive setting. | Grab/toss and quick-pointer nudge implemented. |
| 19. System tray | **Verified docs:** notification-area icon/menu. | Not implemented. |
| 20. Startup behavior | **Verified changelog:** launch-at-login default and setting. | Not implemented; no autostart file is installed. |
| 21. Multiple monitors | **Verified docs/changelog:** choose monitor by identity; return to main if detached. | Not implemented or tested. |
| 22. Full-screen app detection | **Verified docs:** hide during full-screen video, not arbitrary maximized window. | Not implemented. |
| 23. Settings/persistence | **Verified docs/assembly:** settings store and choices. | WebKit localStorage persists settings/custom charms locally. Uninstall preservation not tested. |
| 24. Updates/diagnostics | **Verified docs/package:** Velopack background updates, diagnostics and crash recovery. | No updater, telemetry, or crash upload. GTK startup errors go to stderr. |
| 25. Error handling/recovery | **Verified 2.3.2 package release notes:** GPU reset fallback, pop-up closure, logging redaction and check-in throttle fixes. | Minimal validation and local error toasts; no GPU fallback behavior verified. |
