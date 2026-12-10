# Executable analysis

## Artifact identity and handling

The file `Hangly-win-x64-Setup.exe` was present in the workspace at investigation time. Its original location was left unchanged; a byte-identical copy is in `reference/binaries/`. The source URL was provided by the user, but file provenance was not independently established and the file was not freshly downloaded.

| Property | Result |
|---|---|
| Size | 329,228,269 bytes |
| Workspace mtime | 2026-12-09 15:39:04.275691002 +05:30 |
| SHA-256 | `693eaaf60a014a7af13050ec58796523cc9256ac210f3f55a4ff46b64e3a48e8` |
| Format | PE32, Intel i386, GUI, 6 sections; Windows version resource Hangly 2.3.2 |
| Setup technology | Strings identify “SetupVelopack” / Velopack Setup 1.2.0 |
| Digital signature | PE Security Directory has RVA/size zero; the outer stub has no embedded Authenticode certificate table |
| Execution | Not performed |

Evidence: `research/EVIDENCE/installer-pe-headers.txt`, `installer-strings.txt`, `installer-hashes.txt`, `installer-bsdtar-list.txt`.

## Embedded package

`bsdtar -tf` recognizes an appended NuGet-style archive. Its `Hangly.nuspec` metadata confirms version 2.3.2, x64 Windows RID, and `Hangly.exe` main entry point. The archive contains 713 entries. The app payload has `Hangly.Core.dll` and `Hangly.dll` as x64 .NET assemblies, plus an x64 native `Hangly.exe`, x86 `Hangly_ExecutionStub.exe`, runtime components, WinUI/Win2D assets, graphics/model dependencies, localized resources, and copyrighted charm artwork.

Selected managed assemblies and metadata were extracted without execution into `reference/binaries/extracted/`. No images, charm assets, or executables were extracted for reuse. File formats and SHA-256 hashes are in `EXTRACTION-INVENTORY.md`.

## What could be recovered

- Product version, RID, architecture, entry-point filename, runtime target and package dependency manifest.
- Namespace and type-name metadata from the two .NET assemblies. Examples include `Hangly.Core.Physics.RopeSimulation`, `RopeCurve`, `RopeBead`, `CharmStackLayout`, `RopeTimeProfileTable`, `Hangly.App.Overlay.OverlayWindow`, `OverlayRecovery`, `StudioPipeline`, `TrayIcon`, and `Win32Interop`.
- The charm anchor table as a JSON resource (kept only as research evidence; it is not used by Driftloom).
- Release notes embedded in the package, including crash recovery, log redaction, and an excessive check-in retry correction.

## What was not recovered

No original C# source, PDB files, line mappings, full method bodies, or runtime behavior were obtained. Available tools included GNU `objdump`, `strings`, and `bsdtar`; `dotnet` 10 runtime exists but no SDK, ILSpy, `monodis`, `ildasm`, or REA CLI was available. The installed `dotnet` runtime is not the packaged .NET 9 runtime, and the installer was not launched.

The raw archive contains licensed and unlicensed material. Do not redistribute the extracted binaries, artwork, fonts, icons, models, or assets.
