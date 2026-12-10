# Testing strategy and current results

> Historical note: earlier desktop/build test results below predate the Omarchy-native plugin refocus. Current plugin test status is in [docs/TESTING.md](../docs/TESTING.md).

## Test matrix

| Test | Environment / method | Expected | Actual | Status |
|---|---|---|---|---|
| JS syntax | Node 26.14.0, `npm run check` | Both frontend scripts parse | Passed | **Passed** |
| Physics | Node test runner, 30/60/144 Hz | Anchor pinned, stable bounded rope, comparable frame rate, drag finite | Five physics cases pass | **Passed** |
| UI contract | Node built-in test (HTML IDs/control presence/local resource references) | Every static UI selector exists and resources stay local | See command result below | **Passed** |
| Launcher native detection | Temporary command stubs in `/tmp` | Native command selected first | Passed | **Passed** |
| Launcher Flatpak detection | Fake Flatpak CLI in `/tmp` | Flatpak ID invoked with forwarded args | Passed | **Passed** |
| Launcher missing app | Isolated PATH | Clear non-zero missing-app result | Passed | **Passed** |
| Omarchy plugin schema | Installed Omarchy 4.6 `omarchy plugin validate` | Manifest conforms | Exit 0 | **Passed** |
| Omarchy plugin preview | `omarchy agent look plugin`, cache redirected to `/tmp` | Widget renders | Screenshot generated; tool also printed a `jq parse error` warning | **Passed with warning** |
| Native executable compile | GCC + GTK/WebKit pkg-config | `dist/driftloom` produced | Passed | **Passed** |
| Arch package build | makepkg, workspace only | Valid `.pkg.tar.zst`, dependency check and expected payload | Runtime/build dependencies checked; package built and archive contents listed | **Passed** |
| GTK app startup | Current tool execution environment, XDG data/cache redirected to `/tmp`; default and forced Wayland backends attempted | Window opens and local UI loads | GTK could not open display `:0`; forced Wayland reported no display | **Blocked** |
| Browser screenshot/UI interaction | Chromium headless with temporary profile | Rendered screenshot | Crashpad sandbox denied; process trapped before DOM output | **Blocked** |
| Flatpak manifest parse | Python PyYAML and XML parser | Valid YAML/XML syntax | Both parse | **Passed** |
| Flatpak builder validation/build | flatpak-builder | Build and inspect permissions | Tool absent; no host installation allowed | **Not run / blocked** |
| Native package install/launch/upgrade/remove | Disposable Arch environment | Lifecycle succeeds; data preserved | No container/VM access; app kept uninstalled | **Not run** |
| Wayland transparency/click-through/focus | Omarchy/Hyprland GUI | Behavior documented and stable | No accessible display; feature not implemented | **Not run** |
| Multi-monitor/fullscreen | Physical/compositor runtime | Correct monitor and hide behavior | Feature not implemented/tested | **Not run** |
| Plugin install/remove on Omarchy | User plugin path | Independent reversible lifecycle | Validator only; no install/activation | **Not run** |
| Real native+Flatpak launcher | Both installs present | Correct app launch | Stub-only detection tests | **Not run** |

## Safe test boundary

No system packages were installed, no package manager was invoked to change host state, no app/plugin was installed, and no existing Omarchy/Hyprland configuration was modified. `makepkg` created package files only under `dist/` and temporary staging paths in the workspace.
