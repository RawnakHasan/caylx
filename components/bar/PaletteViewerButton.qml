import QtQuick
import Quickshell.Io

import qs.config
import qs.components
import qs.colors

Rectangle {
    id: root
    // qmllint disable missing-property
    property real size: Appearance.bar.btn.size
    property color btnBg: Appearance.bar.btn.bg
    property real iconSize: Appearance.bar.btn.iconSize
    // qmllint enable missing-property

    width: size
    height: size
    radius: size
    color: btnBg

    MaterialSymbol {
        fill: true
        icon: "colors"
        iconSize: root.iconSize
        iconColor: M3Colors.color.on_primary
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: 1
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: 1
    }

    Process {
        id: ipcProcess
        command: ["qs", "-c", "caylx-v2", "ipc", "call", "ColorPaletteViewer", "toggle"]
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            ipcProcess.running = true;
        }
    }
}
