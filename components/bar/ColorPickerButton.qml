import QtQuick
import Quickshell.Io

import qs.config
import qs.colors
import qs.components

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
        anchors.centerIn: parent
        fill: true
        icon: "colorize"
        iconColor: M3Colors.color.on_primary
        iconSize: root.iconSize
    }

    Process {
        id: ipcProcess
        command: ["hyprpicker", "-a"]
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            ipcProcess.running = true;
        }
    }
}
