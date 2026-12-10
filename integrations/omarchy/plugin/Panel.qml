import QtQuick
import qs.Commons
import qs.Ui

Panel {
  id: root
  moduleName: "driftloom.desktop"
  ipcTarget: ""
  manageIpc: false

  property var anchorItem: null
  property var hostWidget: null
  property var charms: []
  property string charmId: setting("charm", "moon")
  property string ropeStyle: setting("rope", "linen")
  property bool paused: setting("paused", false)
  property var favorites: setting("favorites", [])
  property var recentIds: setting("recent", [])
  property bool favoritesOnly: false
  property string searchQuery: ""
  readonly property var barIdentity: hostWidget || root
  readonly property color ink: bar ? bar.foreground : Color.foreground
  readonly property color accent: Color.accent || "#c6a56c"
  readonly property var charm: {
    for (var i = 0; i < charms.length; ++i) if (charms[i].id === charmId) return charms[i]
    return charms.length ? charms[0] : { label: "Little moon", glyph: "☾" }
  }

  function open() { controller.show(); if (!paused) restart() }
  function close() { controller.hide(); timer.stop() }
  function closeForPopoutSwitch() { popoutSwitchClosing = true; close(); Qt.callLater(function() { root.popoutSwitchClosing = false }) }
  function toggle() { opened ? close() : open() }
  function switchPanel(direction) {
    return bar && typeof bar.switchPanelFrom === "function" ? bar.switchPanelFrom(barIdentity, direction) : false
  }
  function persist(key, value) {
    if (hostWidget) hostWidget.setSetting(key, value)
    if (key === "charm") charmId = value
    if (key === "rope") ropeStyle = value
    if (key === "paused") { paused = value; if (paused) timer.stop(); else restart() }
    if (key === "favorites") favorites = value
    if (key === "recent") recentIds = value
  }
  function chooseCharm(id) {
    persist("charm", id)
    var next = [id]
    for (var i = 0; i < recentIds.length && next.length < 8; ++i)
      if (recentIds[i] !== id) next.push(recentIds[i])
    persist("recent", next)
    restart()
  }
  function toggleFavorite(id) {
    var next = favorites.slice()
    var index = next.indexOf(id)
    if (index >= 0) next.splice(index, 1)
    else next.push(id)
    persist("favorites", next)
  }
  function beginDrag(x, y) {
    if (!points.length) return false
    var end = points[points.length - 1]
    if (Math.hypot(end.x - x, end.y - y) >= 42) return false
    dragging = true; dragX = x; dragY = y; tossVX = 0; tossVY = 0
    return true
  }
  function moveDrag(x, y) {
    if (!dragging) return
    tossVX = Math.max(-18, Math.min(18, (x - dragX) * 0.72))
    tossVY = Math.max(-18, Math.min(18, (y - dragY) * 0.72))
    dragX = x; dragY = y
  }
  function endDrag() {
    if (!dragging) return
    dragging = false
    if (points.length) {
      var end = points[points.length - 1]
      end.px = end.x - tossVX; end.py = end.y - tossVY
      restart()
    }
  }
  function ropeColor(style) {
    if (style === "gold") return "#c9a65d"
    if (style === "berry") return "#b87987"
    if (style === "sea") return "#70aaa0"
    if (style === "night") return "#9d89bf"
    return bar ? bar.foreground : "#c6cbbd"
  }
  readonly property var visibleCharms: {
    var query = searchQuery.trim().toLowerCase()
    return charms.filter(function(item) {
      return (!favoritesOnly || favorites.indexOf(item.id) >= 0)
        && (query === "" || item.label.toLowerCase().indexOf(query) >= 0)
    })
  }
  readonly property var recentCharms: recentIds.slice(0, 4).map(function(id) {
    for (var i = 0; i < charms.length; ++i) if (charms[i].id === id) return charms[i]
    return null
  }).filter(function(item) { return item !== null })

  // Fixed-step Verlet rope. State lives only while the popup is open; user
  // preferences persist through the widget's supported shell.json entry.
  property var points: []
  property real fixedAccumulator: 0
  property real lastFrame: 0
  property bool dragging: false
  property real dragX: 180
  property real dragY: 245
  readonly property int segments: 20
  readonly property real segmentLength: 7.2
  readonly property real gravity: 0.22
  property real tossVX: 0
  property real tossVY: 0
  property var ropeCanvasItem: null
  property int paintCount: 0
  property string lastPaintStyle: ""
  property var lastPaintColorValue: ""
  readonly property bool animationRunning: timer.running

  function restart() {
    if (!points.length) {
      var next = []
      for (var i = 0; i <= segments; ++i) next.push({ x: 180, y: 22 + i * segmentLength, px: 180, py: 22 + i * segmentLength })
      points = next
    }
    lastFrame = 0
    if (!paused) timer.start()
  }
  function simulate(dt) {
    var p = points
    if (!p.length) return
    p[0].x = 180; p[0].y = 22
    for (var i = 1; i < p.length; ++i) {
      var node = p[i]
      if (dragging && i === p.length - 1) { node.x = dragX; node.y = dragY; node.px = dragX; node.py = dragY; continue }
      var vx = (node.x - node.px) * 0.993
      var vy = (node.y - node.py) * 0.993
      node.px = node.x; node.py = node.y
      node.x += vx; node.y += vy + gravity * dt * dt * 60 * 60
    }
    for (var pass = 0; pass < 8; ++pass) {
      p[0].x = 180; p[0].y = 22
      for (var j = 0; j < p.length - 1; ++j) {
        var a = p[j], b = p[j + 1]
        var dx = b.x - a.x, dy = b.y - a.y
        var distance = Math.sqrt(dx * dx + dy * dy) || 0.001
        var correction = (distance - segmentLength) / distance
        if (j === 0) { b.x -= dx * correction; b.y -= dy * correction }
        else { var half = correction * 0.5; a.x += dx * half; a.y += dy * half; b.x -= dx * half; b.y -= dy * half }
      }
      if (dragging) { p[p.length - 1].x = dragX; p[p.length - 1].y = dragY }
    }
    points = p
  }
  function frame(nowMs) {
    var now = nowMs === undefined ? Date.now() : Number(nowMs)
    var elapsed = lastFrame ? Math.min((now - lastFrame) / 1000, 0.05) : 1 / 60
    lastFrame = now
    fixedAccumulator = Math.min(fixedAccumulator + elapsed, 0.05)
    var step = 1 / 120
    while (fixedAccumulator >= step) { if (!paused) simulate(step); fixedAccumulator -= step }
    if (ropeCanvasItem) ropeCanvasItem.requestPaint()
    var moving = dragging
    for (var k = 1; k < points.length && !moving; ++k)
      moving = Math.abs(points[k].x - points[k].px) + Math.abs(points[k].y - points[k].py) > 0.035
    if (paused || !moving) timer.stop()
  }

  Timer {
    id: timer
    interval: 16
    repeat: true
    running: false
    onTriggered: root.frame()
  }

  KeyboardPanel {
    id: panel
    objectName: "driftloom.keyboardPanel"
    anchorItem: root.anchorItem
    owner: root.barIdentity
    bar: root.bar
    open: root.opened
    centerOnBar: false
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(390))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)
    content: PanelKeyCatcher {
      id: catcher
      anchors.fill: parent
      implicitHeight: contentColumn.implicitHeight + Style.space(36)
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(text) {
        if (text === " ") root.persist("paused", !root.paused)
        else if (text === "r" || text === "R") root.restart()
      }
      Flickable {
        anchors.fill: parent
        contentWidth: width
        contentHeight: contentColumn.implicitHeight + Style.space(36)
        clip: true
        Column {
          id: contentColumn
          x: Style.space(18)
          y: Style.space(18)
          width: parent.width - Style.space(36)
          height: implicitHeight
          spacing: Style.space(14)

          Row {
            width: parent.width
            spacing: Style.space(12)
            Text { text: "✦"; color: root.accent; font.pixelSize: 22; anchors.verticalCenter: parent.verticalCenter }
            Column {
              width: parent.width - Style.space(45)
              Text { text: "Driftloom"; color: root.ink; font.family: Style.font.family; font.pixelSize: Style.font.title }
              Text { text: "A little motion for the day"; color: Qt.darker(root.ink, 1.35); font.family: Style.font.family; font.pixelSize: Style.font.bodySmall }
            }
            Item { width: 1; height: 1 }
          }

          Rectangle {
            width: parent.width
            height: 206
            radius: Style.cornerRadius
            color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.055)
            border.color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.12)
            Canvas {
              id: ropeCanvas
              anchors.fill: parent
              anchors.margins: Style.space(8)
              Component.onCompleted: root.ropeCanvasItem = ropeCanvas
              Component.onDestruction: if (root.ropeCanvasItem === ropeCanvas) root.ropeCanvasItem = null
              onPaint: {
                var c = getContext("2d")
                c.clearRect(0, 0, width, height)
                root.paintCount += 1
                root.lastPaintStyle = root.ropeStyle
                root.lastPaintColorValue = root.ropeColor(root.ropeStyle)
                if (root.points.length < 2) return
                c.lineCap = "round"; c.lineJoin = "round"; c.lineWidth = 2.5
                c.strokeStyle = root.lastPaintColorValue
                c.beginPath(); c.moveTo(root.points[0].x, root.points[0].y)
                for (var i = 1; i < root.points.length; ++i) c.lineTo(root.points[i].x, root.points[i].y)
                c.stroke()
                c.fillStyle = "#d3bd82"; c.beginPath(); c.arc(root.points[0].x, root.points[0].y, 3, 0, Math.PI * 2); c.fill()
              }
              MouseArea {
                anchors.fill: parent
                onPressed: function(mouse) {
                  mouse.accepted = root.beginDrag(mouse.x, mouse.y)
                }
                onPositionChanged: function(mouse) { root.moveDrag(mouse.x, mouse.y) }
                onReleased: root.endDrag()
                onCanceled: root.endDrag()
              }
              Text {
                anchors.horizontalCenter: parent.horizontalCenter
                y: root.points.length ? root.points[root.points.length - 1].y - 18 : 190
                text: root.charm.glyph
                color: root.ink
                font.pixelSize: 34
                style: Text.Outline
                styleColor: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.2)
              }
            }
            Text {
              anchors.left: parent.left; anchors.bottom: parent.bottom
              anchors.leftMargin: Style.space(12); anchors.bottomMargin: Style.space(9)
              text: root.dragging ? "Release to swing" : root.paused ? "Paused" : "Drag the charm to play"
              color: Qt.darker(root.ink, 1.3); font.family: Style.font.family; font.pixelSize: Style.font.bodySmall
            }
          }

          Row {
            width: parent.width
            Text { text: "CHARM LIBRARY"; color: Qt.darker(root.ink, 1.28); font.family: Style.font.family; font.pixelSize: Style.font.caption; font.letterSpacing: 1 }
            Text { width: parent.width - Style.space(155); text: root.charm.label; horizontalAlignment: Text.AlignRight; color: root.ink; font.family: Style.font.family; font.pixelSize: Style.font.bodySmall }
          }
          Row {
            width: parent.width
            spacing: Style.space(7)
            Rectangle {
              width: parent.width - Style.space(96); height: Style.space(34); radius: Style.cornerRadius
              color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.045)
              border.color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.12)
              TextInput {
                id: searchInput
                anchors.fill: parent
                anchors.leftMargin: Style.space(10)
                anchors.rightMargin: Style.space(8)
                verticalAlignment: TextInput.AlignVCenter
                color: root.ink
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                text: root.searchQuery
                onTextChanged: if (root.searchQuery !== text) root.searchQuery = text
                Text {
                  anchors.fill: parent
                  verticalAlignment: Text.AlignVCenter
                  text: "Search charms"
                  color: Qt.darker(root.ink, 1.4)
                  font: searchInput.font
                  visible: searchInput.text.length === 0
                }
              }
            }
            Rectangle {
              width: Style.space(89); height: Style.space(34); radius: Style.cornerRadius
              color: root.favoritesOnly ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.18) : Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.045)
              border.color: root.favoritesOnly ? root.accent : Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.12)
              Text { anchors.centerIn: parent; text: root.favoritesOnly ? "♥ Favorites" : "♡ Favorites"; color: root.ink; font.family: Style.font.family; font.pixelSize: Style.font.bodySmall }
              MouseArea { anchors.fill: parent; onClicked: root.favoritesOnly = !root.favoritesOnly; Accessible.name: "Filter favorites"; Accessible.role: Accessible.Button }
            }
          }
          Row {
            width: parent.width
            spacing: Style.space(6)
            visible: root.recentCharms.length > 0
            Text {
              text: "RECENT"
              color: Qt.darker(root.ink, 1.28)
              font.family: Style.font.family
              font.pixelSize: Style.font.caption
              font.letterSpacing: 1
              anchors.verticalCenter: parent.verticalCenter
            }
            Repeater {
              model: root.recentCharms
              delegate: Rectangle {
                required property var modelData
                width: Style.space(30); height: Style.space(30); radius: Style.cornerRadius
                color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.045)
                border.color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.1)
                Text { anchors.centerIn: parent; text: modelData.glyph; color: root.ink; font.pixelSize: 17 }
                MouseArea {
                  anchors.fill: parent
                  onClicked: root.chooseCharm(modelData.id)
                  Accessible.name: "Recent " + modelData.label
                  Accessible.role: Accessible.Button
                }
              }
            }
          }
          Grid {
            width: parent.width
            columns: 6
            spacing: Style.space(5)
            Repeater {
              model: root.visibleCharms
              delegate: Rectangle {
                required property var modelData
                width: Math.floor((parent.width - Style.space(25)) / 6)
                height: width
                radius: Style.cornerRadius
                color: modelData.id === root.charmId ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.2) : Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.045)
                border.color: modelData.id === root.charmId ? root.accent : Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.1)
                Text { anchors.centerIn: parent; text: modelData.glyph; color: root.ink; font.pixelSize: 19 }
                Text { anchors.right: parent.right; anchors.top: parent.top; anchors.rightMargin: 2; anchors.topMargin: 1; text: root.favorites.indexOf(modelData.id) >= 0 ? "♥" : ""; color: root.accent; font.pixelSize: 10 }
                MouseArea {
                  anchors.fill: parent
                  onClicked: root.chooseCharm(modelData.id)
                  Accessible.name: modelData.label
                  Accessible.role: Accessible.Button
                }
                MouseArea {
                  width: Style.space(18); height: Style.space(18); anchors.right: parent.right; anchors.top: parent.top
                  onClicked: { mouse.accepted = true; root.toggleFavorite(modelData.id) }
                  Accessible.name: "Favorite " + modelData.label
                  Accessible.role: Accessible.Button
                }
              }
            }
          }
          Text {
            width: parent.width
            visible: root.visibleCharms.length === 0
            text: root.favoritesOnly ? "No favorite charms yet." : "No charms match this search."
            color: Qt.darker(root.ink, 1.35)
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
            horizontalAlignment: Text.AlignHCenter
          }

          Row {
            width: parent.width
            spacing: Style.space(8)
            Repeater {
              model: ["linen", "gold", "berry", "sea", "night"]
              delegate: Rectangle {
                required property string modelData
                width: (parent.width - Style.space(32)) / 5
                height: Style.space(34)
                radius: Style.cornerRadius
                color: root.ropeStyle === modelData ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.18) : Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.04)
                border.color: root.ropeStyle === modelData ? root.accent : Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.1)
                Text { anchors.centerIn: parent; text: modelData; color: root.ink; font.family: Style.font.family; font.pixelSize: Style.font.bodySmall }
                MouseArea { anchors.fill: parent; onClicked: root.persist("rope", modelData); Accessible.name: "Rope " + modelData; Accessible.role: Accessible.Button }
              }
            }
          }

          Row {
            width: parent.width
            spacing: Style.space(9)
            Rectangle {
              width: Style.space(112); height: Style.space(36); radius: Style.cornerRadius
              color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.055); border.color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, 0.12)
              Text { anchors.centerIn: parent; text: root.paused ? "Resume swing" : "Pause swing"; color: root.ink; font.family: Style.font.family; font.pixelSize: Style.font.bodySmall }
              MouseArea { anchors.fill: parent; onClicked: root.persist("paused", !root.paused); Accessible.role: Accessible.Button }
            }
            Text {
              width: parent.width - Style.space(124)
              text: "Settings save with your bar widget. No background process is used."
              wrapMode: Text.Wrap
              color: Qt.darker(root.ink, 1.35); font.family: Style.font.family; font.pixelSize: Style.font.bodySmall
            }
          }
        }
      }
    }
  }
}
