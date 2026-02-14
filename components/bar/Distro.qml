import QtQuick
import QtQuick.Effects
import Quickshell.Io

import qs.config
import qs.colors

Rectangle {
    id: root
    // qmllint disable missing-property
    height: Appearance.bar.btn.size
    width: Appearance.bar.btn.size
    color: Appearance.bar.btn.bg
    radius: Appearance.bar.btn.size
    // qmllint enable missing-property

    property string distro: "linux"

    Image {
        anchors.centerIn: parent
        source: `root:/assets/distro/${root.distro}-symbolic.svg`
        layer.enabled: true
        layer.effect: MultiEffect {
            brightness: 1.0
            colorization: 1.0
            colorizationColor: M3Colors.color.on_primary
        }
    }

    Process {
        id: ipcProcess
        command: ["qs", "-c", "caylx-v2", "ipc", "call", "Launcher", "toggle"]
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            ipcProcess.running = true;
        }
    }
}
