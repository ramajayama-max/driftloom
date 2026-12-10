# Version comparison

## Verified product artifact version

The local artifact's embedded `Hangly.nuspec` reports package ID/title `Hangly`, version `2.3.2`, channel and RID `win-x64`, architecture x64, `mainExe=Hangly.exe`, and self-contained .NET 9.0.23 runtime configuration. `FileVersion` and `ProductVersion` resources also report 2.3.2. Its release notes include a once-a-day registry/check-in rate fix not present in the public 2.3.2 changelog excerpt.

## Public source/release state

The repository's [releases page](https://github.com/SharanCreatedThis/Hangly-Windows/releases) shows `v2.3.1` as the latest published release, commit prefix `90ec1ae` (verified signed GitHub tag), dated 2026-10-06. The [README](https://github.com/SharanCreatedThis/Hangly-Windows) says Version 2.3.1. The [current changelog](https://github.com/SharanCreatedThis/Hangly-Windows/blob/main/CHANGELOG.md) has `2.3.2 — Unreleased` at the top.

The local 2.3.2 package is not one of the published 2.3.1 assets. The asset checksum published for the v2.3.1 x64 installer is `54fa45d68ab09a274f79254e422887972dd508b2be6883c0bccc984ac72277e7`; the local file checksum is `693eaaf60a014a7af13050ec58796523cc9256ac210f3f55a4ff46b64e3a48e8`.

## Conclusion

**Verified:** local package says 2.3.2; latest public release inspected is 2.3.1; public `main` advertises 2.3.2 as unreleased. **Unknown:** whether the local package was built from current `main`, an unpublished commit, or another tree. No source commit ID is embedded in the inspected NuGet manifest. Exact source/binary match is not claimed. The installer file timestamp in this workspace is 2026-12-09 15:39:04 +05:30; that is filesystem metadata, not proof of download/build provenance.
