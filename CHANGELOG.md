# Changelog

## 0.2.0 — Omarchy-native plugin

- Replaced the standalone GTK launcher integration with a native Quickshell bar widget and anchored popup.
- Added twelve charm choices, interactive rope simulation, drag/toss, five rope styles, pause, and bar-entry persistence.
- Added root-level Omarchy manifest so `omarchy plugin add` can clone and validate this repository directly.
- Removed the standalone GTK application and Arch/Flatpak delivery files from the product.
- Added plugin-specific validation tests and updated installation and development documentation.
- Fixed QML ownership bugs: the animation timer now belongs to the panel root, and canvas painting no longer reaches across the popup's lazy component scope.
- Added an isolated Quickshell smoke harness covering widget press routing, popup lifecycle, settings writes/reload, search/favorites/recents, drag/toss, pause and all rope colors.
