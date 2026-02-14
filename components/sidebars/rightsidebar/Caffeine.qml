import QtQuick
import Quickshell
import Quickshell.Io

import qs.config
import qs.components
import qs.colors

Rectangle {
    id: root
    property bool active: false

    // qmllint disable missing-property
    property real itemWidth: Appearance.sidebar.itemWidth
    property real itemHeight: Appearance.sidebar.itemHeight
    property real inactiveItemCornerRadius: Appearance.sidebar.inactiveItemCornerRadius
    property real activeItemCornerRadius: Appearance.sidebar.activeItemCornerRadius
    property real itemIconSize: Appearance.sidebar.itemIconSize
    // qmllint enable missing-property

    height: root.itemHeight
    width: root.itemWidth
    radius: root.active ? root.activeItemCornerRadius : root.inactiveItemCornerRadius
    color: root.active ? M3Colors.color.primary : M3Colors.color.secondary

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: caffeine.running = true
    }

    Process {
        id: caffeine
        running: true
        command: ["pgrep", "-x", "hypridle"]
        onExited: exitCode => {
            root.active = (exitCode !== 0);
        }
    }

    // Animate radius changes
    Behavior on radius {
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutCubic
        }
    }

    // Animate color changes
    Behavior on color {
        ColorAnimation {
            duration: 300
            easing.type: Easing.OutCubic
        }
    }

    MaterialSymbol {
        icon: "coffee"
        fill: root.active
        iconSize: root.itemIconSize
        iconColor: root.active ? M3Colors.color.on_primary : M3Colors.color.on_secondary
        anchors.centerIn: parent

        // Animate icon color changes
        Behavior on iconColor {
            ColorAnimation {
                duration: 300
                easing.type: Easing.OutCubic
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            Quickshell.execDetached(["sh", "-c", "~/.config/hypr/scripts/caffeine.sh"]);
            root.active = !root.active;
        }
    }
}
