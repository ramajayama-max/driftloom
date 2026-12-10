# Security audit

## Hangly static observations

- The outer installer has no PE certificate table according to `objdump` Security Directory fields. Public release notes also state that the 2.3.1 build was unsigned. The local artifact's origin and publisher signature are not authenticated.
- The bundle is a self-contained .NET/WinUI package with native Windows DLLs, DirectML/ONNX and bundled artwork. It was not executed.
- Upstream privacy docs describe installation identity, city derived server-side from IP, usage events and crash reports. They describe image bytes/names as excluded. The bundled 2.3.2 release notes report a retry-loop fix for clock-skewed check-ins.
- No runtime destination, DNS, registry write, process behavior, or installer side effect was observed. `API-AND-NETWORK.md` distinguishes documentation/strings from runtime evidence.

## Driftloom review

- No network client or subprocess execution exists in the core UI. The Omarchy launcher uses a fixed executable command and a fixed Flatpak ID; it does not interpolate user-controlled strings into a shell.
- Local image types are selected by file picker. SVG is admitted as an image and rendered via `<img>`; SVG external content execution was not specifically tested. For higher assurance, consider rasterizing/sanitizing SVG before storage.
- Image imports are capped at 250 KB and custom item count is capped at eight. The GTK wrapper gives WebKit an app-specific data path at `$XDG_DATA_HOME/driftloom/webkit-data` and cache at `$XDG_CACHE_HOME/driftloom/webkit-cache`; localStorage stays in that profile. Package removal leaves the data path intact. Malformed state JSON is caught on load.
- Flatpak requests Wayland, fallback X11, IPC and DRI only. No network permission or broad host filesystem permission is requested. Portal behavior remains untested.
- Package and runtime tests did not install anything. The app launcher runs as the user; no system service or autostart is created.

## Open work

Dependency CVE scans, AppStream/Flatpak validation, SVG security regression tests, native package dependency install testing, real GTK UI interaction, and Wayland compositor behavior remain unrun.
