import QtQuick
import Quickshell
import qs.Commons
import qs.Ui

ShellRoot {
  id: shell
  property var ropeStyles: ["linen", "gold", "berry", "sea", "night"]
  property int styleIndex: 0
  property int previousPaintCount: 0

  QtObject {
    id: shellConfigStub
    property var entry: ({ id: "driftloom.desktop" })
    property int writes: 0
    function updateEntryInline(id, next) { entry = next; writes += 1 }
  }
  QtObject {
    id: barStub
    property color foreground: "#d8dfcf"
    property color barForeground: "#d8dfcf"
    property color urgent: "#e88c7d"
    property color background: "#181b18"
    property string fontFamily: "sans-serif"
    property string position: "top"
    property int barSize: 26
    property bool vertical: false
    property bool foregroundAnimationEnabled: false
    property QtObject shell: shellConfigStub
    function switchPanelFrom(owner, direction) { return true }
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
  }

  FloatingWindow {
    id: window
    visible: true
    implicitWidth: 440
    implicitHeight: 720
    color: "#171a17"

    DriftloomBarWidget {
      id: driftloom
      x: 18
      y: 8
      bar: barStub
      settings: shellConfigStub.entry
    }
    DriftloomBarWidget {
      id: restoredWidget
      visible: false
      bar: barStub
      settings: shellConfigStub.entry
    }
  }

  function fail(message) {
    console.error("DRIFTLOOM_QML_SMOKE_FAIL: " + message)
    Qt.exit(1)
  }
  function startRopeStyleChecks() {
    styleIndex = 0
    previousPaintCount = driftloom.popupPanel.paintCount
    styleTimer.start()
  }
  function finishChecks() {
    var testPanel = driftloom.popupPanel
    if (testPanel.charmId !== "leaf" || testPanel.recentIds[0] !== "leaf") return fail("selection or recents did not survive widget reload")
    if (testPanel.favorites.indexOf("leaf") < 0) return fail("favorite did not survive widget reload")
    if (testPanel.ropeStyle !== "night" || testPanel.paused !== false) return fail("rope/pause preferences did not survive widget reload")
    if (restoredWidget.selectedCharm.id !== "leaf") return fail("bar charm did not survive widget reload")
    if (!testPanel.animationRunning) return fail("resume did not restart the animation timer")
    driftloom.buttonItem.triggerPress(Qt.LeftButton)
    if (driftloom.opened) return fail("bar click handler did not close popup")
    console.log("DRIFTLOOM_QML_SMOKE_PASS: widget, popup lifecycle, persistence, search, favorites, recents, rope, drag/toss, and five Canvas styles")
    Qt.quit()
  }
  function endpointAtRate(rate) {
    var testPanel = driftloom.popupPanel
    testPanel.paused = true
    testPanel.points = []
    testPanel.fixedAccumulator = 0
    testPanel.lastFrame = 0
    testPanel.restart()
    testPanel.paused = false
    for (var frame = 1; frame <= rate; ++frame) testPanel.frame(frame * 1000 / rate)
    testPanel.paused = true
    return { x: testPanel.points[20].x, y: testPanel.points[20].y }
  }

  Timer {
    id: smokeTimer
    interval: 100
    running: true
    repeat: false
    onTriggered: {
      try {
        driftloom.buttonItem.triggerPress(Qt.LeftButton)
        if (!driftloom.opened) return shell.fail("bar click did not open popup")
        var testPanel = driftloom.popupPanel
        if (!testPanel || !testPanel.ropeCanvasItem) return shell.fail("popup or Canvas did not load")
        var panelWindow = null
        for (var childIndex = 0; childIndex < testPanel.children.length; ++childIndex)
          if (testPanel.children[childIndex].objectName === "driftloom.keyboardPanel") panelWindow = testPanel.children[childIndex]
        if (!panelWindow || !panelWindow.open) return shell.fail("popup open binding not propagated")
        if (testPanel.anchorItem !== driftloom.buttonItem || panelWindow.anchorItem !== driftloom.buttonItem || panelWindow.owner !== driftloom)
          return shell.fail("popup is not anchored and owned by the bar widget")

        testPanel.persist("paused", true)
        if (testPanel.animationRunning) return shell.fail("pause did not stop animation timer")
        var at30 = shell.endpointAtRate(30), at144 = shell.endpointAtRate(144)
        if (Math.hypot(at30.x - at144.x, at30.y - at144.y) > 1.5) return shell.fail("fixed-step simulation diverged across frame rates")
        var beforeY = testPanel.points[20].y
        testPanel.simulate(1 / 120)
        if (testPanel.points[20].y === beforeY) return shell.fail("rope physics did not advance")
        for (var segment = 0; segment < testPanel.points.length - 1; ++segment) {
          var a = testPanel.points[segment], b = testPanel.points[segment + 1]
          if (Math.hypot(b.x - a.x, b.y - a.y) > testPanel.segmentLength + 1.2) return shell.fail("rope constraint exceeded segment limit")
        }

        if (!testPanel.beginDrag(testPanel.points[20].x, testPanel.points[20].y)) return shell.fail("charm drag did not capture endpoint")
        testPanel.moveDrag(testPanel.dragX + 12, testPanel.dragY - 8)
        testPanel.simulate(1 / 120)
        if (Math.abs(testPanel.points[20].x - testPanel.dragX) > 1) return shell.fail("drag did not move endpoint")
        testPanel.endDrag()
        if (testPanel.points[20].px === testPanel.points[20].x) return shell.fail("toss velocity was not retained")
        var tossedX = testPanel.points[20].x, tossedY = testPanel.points[20].y
        testPanel.simulate(1 / 120)
        if (Math.hypot(testPanel.points[20].x - tossedX, testPanel.points[20].y - tossedY) < 0.1) return shell.fail("toss did not move the released charm")

        testPanel.chooseCharm("leaf")
        if (testPanel.charmId !== "leaf" || shellConfigStub.entry.charm !== "leaf" || driftloom.selectedCharm.id !== "leaf") return shell.fail("charm selection did not update and persist")
        if (shellConfigStub.entry.recent[0] !== "leaf") return shell.fail("recent selection did not update")
        testPanel.chooseCharm("star")
        testPanel.chooseCharm("leaf")
        if (testPanel.recentIds.length < 2 || testPanel.recentIds[0] !== "leaf" || testPanel.recentIds[1] !== "star") return shell.fail("recent order or duplicate removal failed")
        if (testPanel.recentCharms.length < 2 || testPanel.recentCharms[0].id !== "leaf" || testPanel.recentCharms[1].id !== "star") return shell.fail("recent row model failed")
        testPanel.searchQuery = "leaf"
        if (testPanel.visibleCharms.length !== 1 || testPanel.visibleCharms[0].id !== "leaf") return shell.fail("search filter failed")
        testPanel.toggleFavorite("leaf")
        if (testPanel.favorites.indexOf("leaf") < 0 || shellConfigStub.entry.favorites.indexOf("leaf") < 0) return shell.fail("favorite add failed")
        testPanel.searchQuery = ""
        testPanel.favoritesOnly = true
        if (testPanel.visibleCharms.length !== 1 || testPanel.visibleCharms[0].id !== "leaf") return shell.fail("favorites filter failed")
        testPanel.favoritesOnly = false
        testPanel.toggleFavorite("leaf")
        if (testPanel.favorites.indexOf("leaf") >= 0) return shell.fail("favorite remove failed")
        testPanel.toggleFavorite("leaf")

        testPanel.persist("paused", false)
        if (testPanel.paused || shellConfigStub.entry.paused !== false) return shell.fail("resume did not persist")
        testPanel.close()
        if (driftloom.opened) return shell.fail("close did not update widget lifecycle")
        testPanel.open()
        if (!driftloom.opened) return shell.fail("reopen did not update widget lifecycle")
        if (shellConfigStub.writes < 7) return shell.fail("Omarchy inline settings API was not called")
        shell.startRopeStyleChecks()
      } catch (error) {
        shell.fail(String(error))
      }
    }
  }

  Timer {
    id: styleTimer
    interval: 100
    repeat: true
    running: false
    onTriggered: {
      try {
        var testPanel = driftloom.popupPanel
        if (styleIndex > 0) {
          if (testPanel.paintCount <= previousPaintCount) return shell.fail("Canvas did not paint rope style " + shell.ropeStyles[styleIndex - 1])
          if (testPanel.lastPaintStyle !== shell.ropeStyles[styleIndex - 1]) return shell.fail("Canvas painted wrong style " + testPanel.lastPaintStyle)
        var fixedColors = { gold: "#c9a65d", berry: "#b87987", sea: "#70aaa0", night: "#9d89bf" }
        if (shell.ropeStyles[styleIndex - 1] === "linen" && !testPanel.lastPaintColorValue) return shell.fail("linen rope style has no stroke color")
        if (fixedColors[shell.ropeStyles[styleIndex - 1]] && testPanel.lastPaintColorValue !== fixedColors[shell.ropeStyles[styleIndex - 1]])
          return shell.fail("wrong stroke color for " + shell.ropeStyles[styleIndex - 1] + ": " + testPanel.lastPaintColorValue)
        }
        if (styleIndex >= shell.ropeStyles.length) {
          stop()
          return shell.finishChecks()
        }
        previousPaintCount = testPanel.paintCount
        testPanel.persist("rope", shell.ropeStyles[styleIndex])
        testPanel.ropeCanvasItem.requestPaint()
        styleIndex += 1
      } catch (error) {
        shell.fail(String(error))
      }
    }
  }
}
