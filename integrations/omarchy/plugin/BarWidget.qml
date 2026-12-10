import QtQuick
import qs.Commons
import qs.Ui

// A tiny rope-and-charm mark in the Omarchy bar, backed by a native popup.
// All state belongs to this bar entry in shell.json; no helper process runs.
BarWidget {
  id: root
  moduleName: "driftloom.desktop"

  readonly property var charms: [
    { id: "moon", label: "Little moon", glyph: "☾" },
    { id: "star", label: "North star", glyph: "✦" },
    { id: "sun", label: "Pocket sun", glyph: "☼" },
    { id: "leaf", label: "Fern leaf", glyph: "❧" },
    { id: "flower", label: "Wild bloom", glyph: "✿" },
    { id: "shell", label: "Sea shell", glyph: "◖" },
    { id: "drop", label: "Rain drop", glyph: "◈" },
    { id: "heart", label: "Warm heart", glyph: "♡" },
    { id: "stone", label: "River stone", glyph: "⬦" },
    { id: "bell", label: "Little bell", glyph: "♧" },
    { id: "cloud", label: "Cloudlet", glyph: "☁" },
    { id: "spark", label: "Tiny spark", glyph: "✧" }
  ]
  readonly property string selectedId: setting("charm", "moon")
  readonly property var selectedCharm: {
    for (var i = 0; i < charms.length; ++i) if (charms[i].id === selectedId) return charms[i]
    return charms[0]
  }
  readonly property bool opened: panelLoader.item ? panelLoader.item.opened === true : false
  readonly property bool popoutSwitchClosing: panelLoader.item ? panelLoader.item.popoutSwitchClosing === true : false
  readonly property var popupPanel: panelLoader.item
  readonly property var buttonItem: button

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  function setSetting(key, value) {
    var next = { id: moduleName }
    for (var name in settings) if (name !== "id") next[name] = settings[name]
    next[key] = value
    settings = next
    if (bar && bar.shell && typeof bar.shell.updateEntryInline === "function")
      bar.shell.updateEntryInline(moduleName, next)
    if (panelLoader.item) panelLoader.item.settings = next
  }
  function injectPanel() {
    if (!panelLoader.item) return
    panelLoader.item.bar = bar
    panelLoader.item.settings = settings
    panelLoader.item.anchorItem = button
    panelLoader.item.hostWidget = root
    panelLoader.item.charms = charms
  }
  function open() { if (panelLoader.item) panelLoader.item.open() }
  function close() { if (panelLoader.item) panelLoader.item.close() }
  function togglePanel() { if (panelLoader.item) panelLoader.item.toggle() }
  function closeForPopoutSwitch() { if (panelLoader.item) panelLoader.item.closeForPopoutSwitch() }
  function handleBarPress(mouseButton) {
    if (mouseButton === Qt.LeftButton) togglePanel()
  }

  Loader {
    id: panelLoader
    active: true
    source: Qt.resolvedUrl("Panel.qml")
    visible: false
    onLoaded: { root.injectPanel(); Qt.callLater(root.injectPanel) }
  }
  onBarChanged: injectPanel()
  onSettingsChanged: injectPanel()

  ShellIpc {
    target: "driftloom.desktop"
    function open(): void { root.open() }
    function close(): void { root.close() }
    function toggle(): void { root.togglePanel() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.selectedCharm.glyph
    tooltipText: "Driftloom · " + root.selectedCharm.label
    fontSize: 15
    onPressed: function(mouseButton) { root.handleBarPress(mouseButton) }
  }
}
