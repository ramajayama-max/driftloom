# Environment discovery

Date: 2026-12-09 (Asia/Kolkata). Workspace: `/home/ramajayam/Projects/Hangley`.

| Area | Verified observation |
|---|---|
| Distribution | Omarchy 4.6.0, Arch-derived (`/etc/os-release`; `omarchy version` => 4.6.0-1) |
| Kernel / architecture | Linux 7.3.6-15-omarchy, x86_64 |
| Session | Wayland / Hyprland environment variables were present. Hyprland package 0.57.2-12. `hyprctl version` timed out. A GTK launch in the tool execution context could not open display `:0`, so compositor/window operation is not verified. |
| Rust / Cargo | Rust 1.100.1 and Cargo 1.100.1 available under `~/.rustup`; no Rust GUI crates found in Cargo source cache. |
| Node / npm | Node v26.14.0; npm 11.21.3 |
| Tauri / React | Tauri CLI and cached Tauri crates not found; React/Vite dependencies are not used. Shell network DNS is unavailable, so no package downloads were attempted. |
| GTK / WebKit | GTK 3.24.52 and WebKitGTK 4.1 (WebKit 2.54.3) development pkg-config files available. GCC 16.2.0 compiles the desktop wrapper. |
| .NET | `dotnet` 10.0.14 runtime exists; no SDK, .NET 9 runtime, ILSpy, `monodis`, or `ildasm`. |
| Flatpak | `flatpak` and `flatpak-builder` absent. |
| Containers | `podman`, `docker`, `systemd-nspawn`, and `bwrap` commands exist. Podman cannot create `/run/user/1000/libpod` in the restricted context; Docker daemon socket access is denied. No isolated build container could be started. |
| Arch packaging | `makepkg`, `pacman`, `yay`, `fakeroot`, and `zstd` available. No package installation performed. |
| Static tools | `git`, `file`, `sha256sum`, `strings`, `objdump`, `bsdtar`, GCC. No 7-Zip, binwalk, or standalone PE/.NET decompiler. `bsdtar` could list/extract selected files from embedded archive. |
| Omarchy | Installed shell plugin docs specify `manifest.json`, `bar-widget`, `entryPoints.barWidget`; user plugins reside under `~/.config/omarchy/plugins/<id>/`. `omarchy plugin validate` exists and passed on this workspace plugin. |
| Disk | 297 GB available at discovery. |
| Git | Initial discovery found an empty, read-only `.git` directory. With explicit publishing authorization, the project was initialized on `main` and configured with the owner-supplied `origin`; remote checks are blocked by GitHub DNS failure. |
| Network | Shell attempt to clone official GitHub repo failed DNS. Read-only web browsing could load official rendered README, changelog, release, privacy and notice pages. |

## Installer provenance

`Hangly-win-x64-Setup.exe` existed in the workspace before this turn's inspection. Its filesystem mtime is recorded in `EXECUTABLE-ANALYSIS.md`; provenance from the supplied URL is unverified. A byte-identical copy is stored under `reference/binaries/`.

## Isolated build assessment

No isolated container or VM can currently be started, and no Windows VM is available/used. Native builds/tests run as unprivileged workspace commands with output under the workspace or `/tmp`; no packages were installed and no host configuration was changed. The UI startup attempt failed because the execution context could not open a display.
