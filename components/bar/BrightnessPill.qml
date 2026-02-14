import QtQuick
import Quickshell.Io

import qs.colors
import qs.components
import qs.components.styled
import qs.services

Pill {
    id: root
    // Process for increasing brightness
    Process {
        id: increaseProc
        command: ["brightnessctl", "set", "5%+"]
    }

    // Process for decreasing brightness
    Process {
        id: decreaseProc
        command: ["brightnessctl", "set", "5%-"]
    }

    Timer {
        id: hideTimer
        interval: 1000
        onTriggered: root.shouldShowOsd = false
    }

    backgroundColor: M3Colors.color.surface_container_high
    leftBubbleColor: M3Colors.color.primary

    leftContent: MaterialSymbol {
        anchors.centerIn: parent
        fill: true
        icon: "light_mode"
        iconColor: M3Colors.color.on_primary
    }
    rightContent: StyledText {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 1
        text: Math.floor((BrightnessService.currentBrightness / BrightnessService.maxBrightness) * 100)
        color: M3Colors.color.primary
    }

    // Configure the MouseArea
    mouseArea.enabled: true
    mouseArea.acceptedButtons: Qt.LeftButton
    mouseArea.cursorShape: Qt.PointingHandCursor
    mouseArea.onWheel: wheel => {
        if (wheel.angleDelta.y > 0) {
            // Scroll up - increase brightness
            increaseProc.running = true;
        } else if (wheel.angleDelta.y < 0) {
            // Scroll down - decrease brightness
            decreaseProc.running = true;
        }
    }
}
