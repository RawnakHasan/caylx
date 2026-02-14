import QtQuick
import Quickshell
import QtQuick.Layouts
import Quickshell.Io

import qs.components.paletteViewer
import qs.config

FloatingWindow {
    id: root

    // ─── State ─────────────────────────────────────────────────────
    property bool isOpen: false

    // ─── Window sizing ─────────────────────────────────────────────
    property real minWidthFactor: Appearance.paletteViewer.minWidthFactor
    property real minHeightFactor: Appearance.paletteViewer.minHeightFactor

    // ─── Window appearance ─────────────────────────────────────────
    property string windowTitle: Appearance.paletteViewer.windowTitle
    property real backgroundOpacity: Appearance.paletteViewer.backgroundOpacity
    property color bgColor: Appearance.paletteViewer.colorBg

    minimumSize {
        width: Screen.width * minWidthFactor
        height: Screen.height * minHeightFactor
    }

    title: windowTitle
    visible: isOpen
    color: Qt.rgba(
        bgColor.r,
        bgColor.g,
        bgColor.b,
        backgroundOpacity
    )

    // ─── Focus & content ───────────────────────────────────────────
    FocusScope {
        anchors.fill: parent
        focus: true

        Keys.onEscapePressed: root.isOpen = false

        Swatches { }
    }

    // ─── IPC ───────────────────────────────────────────────────────
    IpcHandler {
        target: "ColorPaletteViewer"

        function open(): void   { root.isOpen = true }
        function close(): void  { root.isOpen = false }
        function toggle(): void { root.isOpen = !root.isOpen }
    }
}
