#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
omarchy_path=${OMARCHY_PATH:-/usr/share/omarchy}
shell_source="$omarchy_path/shell"
if ! command -v quickshell >/dev/null 2>&1 || [[ ! -d $shell_source ]]; then
  echo "Quickshell and Omarchy shell sources are required for this isolated smoke test." >&2
  exit 2
fi

test_root=$(mktemp -d "${TMPDIR:-/tmp}/driftloom-qml-smoke.XXXXXX")
trap 'rm -rf -- "$test_root"' EXIT
config_dir="$test_root/config"
mkdir -p "$config_dir/Ui"
mkdir -p "$test_root/home" "$test_root/config-home" "$test_root/data" "$test_root/cache" "$test_root/state"
mkdir -m 700 "$test_root/runtime"

for source in "$shell_source"/*; do
  name=$(basename -- "$source")
  [[ $name == shell.qml ]] && continue
  if [[ $name == Ui ]]; then
    cp -a -- "$source"/. "$config_dir/Ui/"
    cp -- "$repo_root/tests/quickshell/KeyboardPanel.qml" "$config_dir/Ui/KeyboardPanel.qml"
  else
    ln -s -- "$source" "$config_dir/$name"
  fi
done

cp -- "$repo_root/integrations/omarchy/plugin/Panel.qml" "$config_dir/Panel.qml"
cp -- "$repo_root/integrations/omarchy/plugin/BarWidget.qml" "$config_dir/DriftloomBarWidget.qml"
cp -- "$repo_root/tests/quickshell/smoke.qml" "$config_dir/smoke.qml"

log="$test_root/quickshell.log"
set +e
HOME="$test_root/home" OMARCHY_PATH="$omarchy_path" \
  XDG_CONFIG_HOME="$test_root/config-home" XDG_DATA_HOME="$test_root/data" \
  XDG_CACHE_HOME="$test_root/cache" XDG_STATE_HOME="$test_root/state" \
  XDG_RUNTIME_DIR="$test_root/runtime" QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software \
  timeout 20 quickshell -p "$config_dir/smoke.qml" --no-color >"$log" 2>&1
status=$?
set -e
cat "$log"
if [[ $status -ne 0 ]] || ! rg -q 'DRIFTLOOM_QML_SMOKE_PASS' "$log"; then
  echo "Isolated Quickshell smoke test failed (exit $status)." >&2
  exit 1
fi
