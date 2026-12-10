# Testing

## Automated checks

| Check | Status | Evidence |
|---|---|---|
| Root Omarchy plugin manifest validation | Passed | `omarchy plugin validate .` exited 0 |
| Existing JavaScript rope regression tests | Passed | Five regression checks in `npm test` |
| Plugin static structure and feature contract | Passed | `tests/omarchy-plugin.test.mjs` |
| QML component load / logic | Passed in isolated Quickshell | `bash tests/quickshell-smoke.sh` loaded the actual BarWidget and Panel components with a test-only `KeyboardPanel` stand-in |
| Bar press and popup lifecycle | Passed in isolated Quickshell | `WidgetButton.triggerPress` opened/closed the panel; anchor and owner identities were asserted |
| Preferences / reload | Passed against shell API stub | Charm, recent, favorite, rope and pause writes were read by a reconstructed widget |
| Search / favorites | Passed in isolated Quickshell | Search and favorites filters plus favorite add/remove were exercised |
| Rope / drag / toss | Passed in isolated Quickshell | Rope step, pointer capture, endpoint movement and release velocity were checked |
| Five rope colors | Passed in isolated Quickshell | Canvas painted all five styles and checked each configured stroke color |
| Top-bar glyph preview | Rendered with warning | `omarchy agent look plugin . --out /tmp/driftloom-topbar.png` rendered 27×26 widget; tool logged a `jq parse error` and `KeyboardPanel unavailable` |
| Real popup QML preview | Blocked by no compositor | Preview uses offscreen mode because `hyprctl` cannot reach a socket; `KeyboardPanel` depends on Wayland `PanelWindow`/layer-shell and cannot load there |
| Runtime popup / bar placement | Not run | Omarchy shell was not running; live bar changes are prohibited |
| Install / enable / disable / remove | Not run | The plugin must remain uninstalled and inactive; command syntax was checked against installed Omarchy scripts |
| Git remote verification / push | Blocked | GitHub DNS resolution failed; saved `gh` token is invalid. Local repository is initialized on `main` with `origin` configured. |

## Manual test matrix for a disposable Omarchy profile

1. Add the Git repository with `omarchy plugin add <url> --enable`; verify the bar placement prompt and widget glyph.
2. Click the glyph; verify the popup anchors to that widget and a second click closes it.
3. Select each charm and rope color; verify the bar glyph and panel update immediately and persist after shell restart.
4. Drag the charm and release in multiple directions; verify bounded rope constraints and a visible toss.
5. Pause and resume; verify simulation stops and restarts.
6. Open another Omarchy popup; verify the Driftloom popout closes according to shell coordination.
7. Disable and re-enable; verify no duplicate widget or process. Omarchy's `setEnabled(false)` removes the bar layout entry; the plugin remove command disables before deleting its Git clone.
8. Repeat under light/dark themes, scaling, vertical bar placement, multiple displays and shell restart.

No result in this manual matrix is claimed as passed in this development environment.
