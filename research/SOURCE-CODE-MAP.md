# Source code map

## Access and evidence

The official GitHub repository page and rendered README/changelog are available through the web research channel, but `git clone` and source-tree pages could not be retrieved by shell/browser tree navigation in this environment. The local checkout directory remains empty. Therefore paths below are the architecture map stated in the official README, cross-checked against assembly namespace strings, rather than a locally line-numbered source audit.

Repository: [SharanCreatedThis/Hangly-Windows](https://github.com/SharanCreatedThis/Hangly-Windows). The rendered [README](https://github.com/SharanCreatedThis/Hangly-Windows#how-it-is-put-together) describes the architecture at lines 269–286 of the page; local evidence is in `reference/binaries/extracted/Hangly.Core.dll` and `Hangly.dll` (SHA-256 values in `EXTRACTION-INVENTORY.md`).

## Documented source layout

| Path from official README | Responsibility described by the project | Evidence class |
|---|---|---|
| `src/Hangly.Core/Physics/` | Verlet solver, cord curve, beads, charm-stack layout | Verified by README; core assembly contains `Hangly.Core.Physics`, `RopeSimulation`, `RopeCurve`, `RopeBead`, `CharmStackLayout` strings |
| `src/Hangly.Core/Models/` | Charms, rope styles, anchor table, time-of-day profiles | Verified by README; assembly strings include `CharmAnchors`, `RopeStyleTable`, `RopeTimeProfileTable` |
| `src/Hangly.Core/Notifications/` | Update card and broadcast rules | Verified by README; assembly strings include notification models/state |
| `src/Hangly.Core/Settings/` | Settings and persistence model | README path; assembly strings include `SettingsStore`, `LibrarySettings`, `OverlaySettings` |
| `src/Hangly.Core/Registry/` | Installation registry sync | README path; `RegistrySync` and registry request/response strings in assembly |
| `src/Hangly.Core/Analytics/` | Analytics domain events | README path; analytics namespaces and event type strings present |
| `src/Hangly.Core/Crashes/` | Crash data model | README path; crash namespaces/types present |
| `src/Hangly.App/Overlay/` | Transparent click-through window, frame loop and renderer | Verified by README; app assembly includes `OverlayWindow`, `OverlayRecovery`, `OverlayMetrics` |
| `src/Hangly.App/Customize/` and `Studio/` | Library, Create, Appearance, About and import studio | Verified by README; namespaces/types present in app assembly |
| `src/Hangly.App/Tray/` | Windows notification-area icon/menu | Verified by README; app assembly includes `TrayIcon` |
| `src/Hangly.App/Interop/` | Narrow Win32 surface for overlay | Verified by README; app assembly includes `Win32Interop`, `WindowNative` |
| `src/Hangly.App/Services/` | Displays, startup, updates and diagnostics | Verified by README; app assembly includes update, display, install and crash types |
| `tests/Hangly.Core.Tests/` | Cross-platform core tests | README and release instructions identify tests; tests were not retrieved |

## Entry points and dependencies

The official README calls `src/Hangly.App` the Windows head and gives `dotnet run --project src/Hangly.App/Hangly.App.csproj -c Release -r win-x64 -p:Platform=x64` as the Windows build/run entry point. The app is documented as C# on .NET 9, WinUI 3, Win2D, with Velopack, ONNX Runtime DirectML and SkiaSharp dependencies. The installer bundle confirms .NET 9 and the packaged dependency graph; see `DEPENDENCY-AND-LICENSE-REVIEW.md`.

## Important limits

The local extracted payload is compiled IL/native binaries, not original C# source. `strings` exposes metadata/type identifiers but does not recover method bodies or prove control flow. No exact file/line references are asserted. Exact source paths and method line numbers require a locally available official repository checkout. See `VERSION-COMPARISON.md` for the exact-version mismatch.
