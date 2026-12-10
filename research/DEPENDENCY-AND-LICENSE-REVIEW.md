# Dependency and license review

## Hangly code and asset boundary

The official repository identifies the code as MIT. Its `NOTICE.md` explicitly excludes charm art under `src/Hangly.App/Assets/Charms/`, branding sources, app icon, Hangly name and wordmark; those are stated as © 2026 sharancreatedthis, all rights reserved. We did not use any of those assets, the original brand, catalogue, or source code in Driftloom.

## Upstream dependencies

The official README and package `Hangly.deps.json` identify:

| Dependency | Purpose / evidence | License status |
|---|---|---|
| .NET 9 / Windows App SDK / WinUI 3 | App framework; `.runtimeconfig.json` targets `net9.0`, bundled framework 9.0.23 | Microsoft's component terms apply; no upstream code is redistributed here |
| Win2D / Microsoft.Graphics.Canvas | Rope and charm drawing | Repository notice identifies MIT for Win2D |
| Velopack 1.2.0 | Installer/update system; setup stub strings and package deps | Repository notice identifies MIT |
| ONNX Runtime DirectML 1.24.4 and managed runtime 1.24.4 | Subject extraction on Windows | Repository notice identifies MIT; DirectML redistribution terms apply |
| SkiaSharp 4.152.1 and NativeAssets.Win32 | Bitmap drawing/import thumbnails | Repository notice identifies MIT |
| Microsoft.Web.WebView2 1.0.3719.77 | Embedded web engine dependency in package graph | Microsoft terms; not reused |
| Microsoft.WindowsAppSDK packages | Windows APIs and projections | Microsoft terms; not reused |
| `isnet-general-use` ONNX model | Subject extraction | Notice says Apache-2.0 and model is fetched at build time upstream with SHA-256 verification |

This is a scoped review of the dependencies named by upstream documentation/package metadata, not a full license scan of every bundled runtime file. The original NuGet package contains many Microsoft framework/native files. No file was copied into Driftloom.

## Driftloom licenses

Driftloom's original code is currently MIT (`LICENSE`). The desktop binary links to host GTK 3 and WebKitGTK 4.1, which are declared as Arch runtime dependencies and provided by the GNOME Flatpak runtime. This host's packages are not vendored. No npm dependency is used.

## Sources

- [Hangly README](https://github.com/SharanCreatedThis/Hangly-Windows) (frameworks and architecture)
- [Hangly NOTICE](https://github.com/SharanCreatedThis/Hangly-Windows/blob/main/NOTICE.md) (art and license scope)
- `reference/binaries/extracted/Hangly.deps.json`, `Hangly.nuspec`, `Hangly.runtimeconfig.json`
