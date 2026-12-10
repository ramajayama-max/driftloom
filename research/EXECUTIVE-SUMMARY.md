# Executive summary

## Findings

- The supplied product artifact was already present in the workspace as `Hangly-win-x64-Setup.exe`. Its provenance is unverified; it was not downloaded by this investigation. SHA-256: `693eaaf60a014a7af13050ec58796523cc9256ac210f3f55a4ff46b64e3a48e8`.
- Static inspection identifies the outer executable as a PE32 x86 Windows GUI Velopack 1.2.0 setup stub. A bundled NuGet-style archive identifies the product package as Hangly 2.3.2, `win-x64`, self-contained .NET 9.0.23. The app payload contains x64 managed assemblies, native Windows components and resources. The installer was not run.
- The official public repository page currently identifies its latest released tag as `v2.3.1` at commit prefix `90ec1ae`; public `main` advertises 2.3.1 and its changelog labels 2.3.2 unreleased. The bundled 2.3.2 package includes release-note text, including a check-in rate fix absent from the current top changelog entry. Exact source-to-binary correspondence is therefore **not verified**.
- Official README documentation describes a C#/.NET 9 split between platform-independent `Hangly.Core` and Windows `Hangly.App` (WinUI 3, Win2D, Win32 interop). The extracted assembly metadata confirms core namespaces covering Physics, Models, Settings, Registry, Analytics, Crashes, Studio and other systems. Method bodies were not decompiled because no ILSpy/REA tool is installed and external shell downloads are unavailable.
- The repo says code is MIT, while charm art, Hangly identity and icon are excluded from that license. No Hangly code or assets were copied into Driftloom.

## Current Driftloom status

The product was refocused as an Omarchy Quickshell top-bar plugin. Its root manifest targets the installed third-party Git plugin workflow; the QML bar widget opens an anchored charm picker with a 20-segment Verlet rope, drag/toss input, five rope colors, pause, and bar-entry persistence. The prior standalone GTK prototype and Arch/Flatpak delivery definitions were removed from the product; previous source research and the JavaScript physics regression fixture remain.

Verified in the workspace: `omarchy plugin validate .`, JavaScript syntax checks, five physics regression checks, plugin structure checks, a bar glyph preview, and an isolated Quickshell smoke run of the actual widget and panel with a test-only `KeyboardPanel` stand-in. That run found and fixed a root-scope timer reference and a Canvas reference crossing the lazy-content component scope. It exercised press routing, open/close state, anchor ownership, settings writes/reconstruction, filters, recents, rope motion, drag/toss, pause and all rope colors.

The preview tool selected offscreen mode because `hyprctl` could not reach a compositor socket. Omarchy's `KeyboardPanel` wraps a Wayland layer-shell `PanelWindow`, which cannot be loaded by that offscreen preview; the same error appeared for the installed Clock widget. The live layer-shell popup, actual position, physical pointer events and disk-backed shell.json persistence remain unverified. The plugin was not installed or enabled.

The project was published to the owner-supplied `https://github.com/ramajayama-max/driftloom` repository on `main`. Git push succeeded, then `git fetch` verified that remote `main` exactly matches the local commit and contains 49 tracked files. A real Omarchy plugin install and live bar interaction remain untested.

## Classification

- **Verified:** local PE/package metadata, archive contents, hashes, official repo README/changelog/release page/notice/privacy docs, local build and tests listed above.
- **Inferred:** public `main` 2.3.2 work may be related to the local 2.3.2 payload, but there is no release commit/hash link to prove it.
- **Unknown:** installer provenance/signature trust, exact source commit for the installer, recovered method bodies, actual runtime network traffic, real Flatpak install behavior, true compositor click-through and multi-monitor behavior.

See the [environment report](ENVIRONMENT.md), [source map](SOURCE-CODE-MAP.md), [version comparison](VERSION-COMPARISON.md), [security report](SECURITY-AUDIT.md), and [test matrix](TESTING-STRATEGY.md).
