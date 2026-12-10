# Extraction inventory

## Outer installer

`file`, `objdump -x`, `strings`, SHA-256 and `bsdtar -tf` were used. Listing the archive was read-only; no code was run. `bsdtar` listed 713 package members. The complete path listing is retained in `research/EVIDENCE/installer-bsdtar-list.txt` for private analysis. It includes the application files, .NET runtime, Windows/WinUI native dependencies, localized resources, charm SVGs, anchor JSON, and other bundled assets.

## Selected files extracted

Only the following files were materialized under `reference/binaries/extracted/`; no executable was launched and no artwork was extracted:

| File | Size | Format / observation | SHA-256 |
|---|---:|---|---|
| `Hangly.nuspec` | 2,859 | XML; package 2.3.2, win-x64, .NET app entry point | `40c57546f4788ebc7aaf6d7320d36f54313e279c90a525e5402129c48b33c9cf` |
| `Hangly.runtimeconfig.json` | 429 | JSON; net9.0, Microsoft.NETCore.App 9.0.23 self-contained | `1a797d54c370a5af373b65712709d2b3e40c8f9577983917b6c5abd1032c502d` |
| `Hangly.deps.json` | 51,065 | JSON; 24 dependency graph entries | `2c1d5713493a25119a9fdd9aa49dd4e3da494d88cfe7650b4be0286f286e2fa9` |
| `Hangly.Core.dll` | 488,448 | x64 managed .NET assembly | `bc0875d6ea1ccfa87cb467926a3f43d606ab1b63a0c37e801c99c0f322a44327` |
| `Hangly.dll` | 831,488 | x64 managed .NET assembly | `a81498e0c382d26754288821df41803f2e4b567ce2944ef98a732a13e580c6d2` |
| `Hangly.exe` | 373,248 | x64 native Windows GUI PE | `5aadef205867447bac7a4adf7c0f324769b97ed277ee44d4bb28cfaa9b1439b3` |
| `Hangly_ExecutionStub.exe` | 608,768 | x86 native Windows GUI PE | `b33ae926b8c938aebe5394fefc578a78a1cad60b5cfd97e5e915479b3a9a4792` |
| `CharmAnchors.json` | 88,872 | JSON; version 1, tolerance 0.005, `charms` table | `0b23ea7e7187a1137751600eb8b0f1ddfc7c688c4881df7559c97e1a3959e1eb` |

The extracted `CharmAnchors.json` is for research only and must not be packaged into Driftloom. This inventory is not a complete list of all 713 members; use the retained path list for details.
