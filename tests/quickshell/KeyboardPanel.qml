import QtQuick

// Test-only stand-in for Omarchy's layer-shell window. The real component
// requires a Wayland compositor with layer-shell; the preview environment
// runs offscreen. This preserves the properties/lifecycle the plugin binds.
Item {
  id: root
  property Item anchorItem: null
  property var owner: null
  property QtObject bar: null
  property bool open: false
  property int contentWidth: 0
  property int contentHeight: 0
  property Item focusTarget: null
  property bool centerOnBar: false
  property Component content: null
  readonly property Item loadedContent: loader.item
  readonly property real loadedContentHeight: loader.item ? loader.item.implicitHeight : 0

  function fittedContentWidth(width) { return width }
  function fittedContentHeight(height) { return height + 36 }

  Loader {
    id: loader
    anchors.fill: parent
    active: root.open
    sourceComponent: root.content
  }
}
