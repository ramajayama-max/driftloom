import assert from 'node:assert/strict';
import { readFileSync, existsSync } from 'node:fs';

const manifest = JSON.parse(readFileSync(new URL('../manifest.json', import.meta.url), 'utf8'));
assert.equal(manifest.id, 'driftloom.desktop');
assert.deepEqual(manifest.kinds, ['bar-widget']);
assert.equal(manifest.entryPoints.barWidget, 'integrations/omarchy/plugin/BarWidget.qml');
assert.ok(existsSync(new URL(`../${manifest.entryPoints.barWidget}`, import.meta.url)));
assert.ok(existsSync(new URL('../integrations/omarchy/plugin/Panel.qml', import.meta.url)));

const widget = readFileSync(new URL('../integrations/omarchy/plugin/BarWidget.qml', import.meta.url), 'utf8');
const panel = readFileSync(new URL('../integrations/omarchy/plugin/Panel.qml', import.meta.url), 'utf8');
for (const term of ['BarWidget', 'WidgetButton', 'ShellIpc', 'togglePanel', 'setSetting']) assert.ok(widget.includes(term), `bar widget missing ${term}`);
for (const term of ['KeyboardPanel', 'PanelKeyCatcher', 'Canvas', 'simulate(dt)', 'segments: 20', 'MouseArea', 'visibleCharms', 'toggleFavorite', 'Search charms', 'persist("charm"', 'persist("rope"', 'persist("paused"']) assert.ok(panel.includes(term), `panel missing ${term}`);
assert.ok(!widget.includes('driftloom-launch'), 'top bar must not launch a separate app');
assert.ok(!panel.includes('Qt.alpha('), 'use supported Qt color construction');
console.log('Omarchy plugin structure and feature contract passed');
