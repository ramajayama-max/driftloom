# Feature breakdown

Evidence here comes from the official README, changelog, release notes embedded in the local 2.3.2 package, and assembly metadata. It is documentation/binary evidence, not runtime observation. The checklist summarizes findings and Linux implications; details are in `BEHAVIOUR-MATRIX.md`.

## Confirmed or documented behavior

- Desktop overlay: transparent, click-through except for the charm, always-on-top or on desktop; Windows-specific Win32 windowing.
- Rope: 20 segments, Verlet, fixed 240 Hz; nine named visual styles; standard/elastic motion; rope/bead positions and charm stack are modeled in `Hangly.Core`.
- Charms: up to three, per-charm weight, in order; anchor table connects rope at top/ring. 161 charms in 21 collections in the public README state.
- Library: collection browsing, search, favorites for charms/ropes, recent charms, rope shelf and keyboard navigation.
- Creator Studio: local photo/image import, subject cutout on the PC, background handling, sizing/weight/fill controls, preview and save; package metadata includes DirectML/ONNX and Skia.
- UI/settings: Library, Create, Appearance, About; size/position/opacity/glow/rope length/motion/sound and behavior options.
- Motion: mouse interaction/reactive behavior, time-of-day physics profiles, charm sound synthesis, glow, Spider-Man entrance; selected display and full-screen video auto-hide.
- Windows shell integration: tray icon/menu, startup setting, monitor selection, update and crash recovery.
- Network/privacy: repository privacy document describes Firebase registry, Google Analytics, crash reports, GitHub release checks/downloads, and no upload of imported image bytes. Exact endpoints are partly discoverable in assembly strings; see `API-AND-NETWORK.md`.

## Conflicts / unknowns

Public README text says SVG can be imported in Create, while the 2.3.0 changelog says SVG imports were removed. The local 2.3.2 package notes do not settle the conflict. The 2.3.2 product-version resource is verified, but exact relation of its code to public source is unknown. No runtime screenshots or tests of Hangly were performed.

## Linux recreation choices

Implemented: one-to-three charm stack (limited simulation attachment), fixed-step Verlet rope, drag interaction, five original rope looks, search, favorites, recents, custom image storage, local settings, reduced motion, and keyboard shortcuts.

Not implemented: global desktop click-through/always-on-desktop overlay, Windows tray/launch-on-login, full-screen video detection, multi-monitor routing, 161-charm licensed catalog, complex anchor map, per-charm collisions/weights, sound synthesis, glow profiles, subject segmentation, updater, analytics, crash service, and pop-up/update notifications. These are either platform-specific, asset-heavy, or beyond the initial independently verifiable implementation. Driftloom has no telemetry or update requests.
