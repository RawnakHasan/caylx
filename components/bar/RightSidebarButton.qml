import QtQuick
import Quickshell.Io

import qs.components
import qs.colors
import qs.config

Rectangle {
    // qmllint disable missing-property
    height: Appearance.bar.btn.size
    width: Appearance.bar.btn.size
    color: M3Colors.color.primary
    radius: Appearance.bar.btn.size
    // qmllint enable missing-property

    MaterialSymbol {
        anchors.centerIn: parent
        icon: "side_navigation"
        iconColor: M3Colors.color.on_primary
        fill: true
    }

    Process {
        id: ipcProcess
        command: ["qs", "-c", "caylx-v2", "ipc", "call", "RightSidebar", "toggle"]
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            ipcProcess.running = true;
        }
    }
}
